import 'package:isar_community/isar.dart';
import 'package:lootree/data/mappers/local/catalog_mapper.dart';
import 'package:lootree/data/models/local/catalog_item_model.dart';
import 'package:lootree/data/models/local/collection_node_model.dart';
import 'package:lootree/data/models/local/inventory_item_model.dart';
import 'package:lootree/domain/entities/catalog_item.dart';
import 'package:lootree/domain/entities/enums.dart';
import 'package:lootree/domain/entities/inventory_item.dart';
import 'package:lootree/domain/repositories/inventory_repository.dart';
import '../mappers/local/inventory_mapper.dart';

const int isarMaxInt = 9223372036854775807;

class IsarInventoryRepository implements InventoryRepository {
  final Isar _isar;

  const IsarInventoryRepository(this._isar);

  // ==========================================
  // CREATE
  // ==========================================

  @override
  Future<int> createItem(InventoryItem item) async {
    if (item.id != null) {
      throw ArgumentError('Cannot create an item: id must be null.');
    }

    final itemModel = item.toIsar();

    CatalogItemModel? catalogItem;

    if (itemModel.catalogId != null) {
      catalogItem = await _isar.catalogItemModels.get(itemModel.catalogId!);
      if (catalogItem != null) {
        itemModel.catalogName = catalogItem.name;
        itemModel.catalogItemCode = catalogItem.itemCode;
      }
    }

    final newId = await _isar.inventoryItemModels.put(itemModel);

    // Save IsarLinks
    if (catalogItem != null) {
      itemModel.catalogRef.value = catalogItem;
      await itemModel.catalogRef.save();
    }

    if (itemModel.collectionId != null) {
      final collectionNode = await _isar.collectionNodeModels.get(
        itemModel.collectionId!,
      );
      if (collectionNode != null) {
        itemModel.collectionRef.value = collectionNode;
        await itemModel.collectionRef.save();
      }
    }

    if (itemModel.parentId != null) {
      final parent = await _isar.inventoryItemModels.get(itemModel.parentId!);
      if (parent == null) {
        throw StateError(
          'Cannot assign to parent: Parent item with ID ${itemModel.parentId} does not exist.',
        );
      }

      // Maintain Isar graph relationship
      parent.consistsOf.add(itemModel);
      await parent.consistsOf.save();

      // Update the children counter for the parent
      await _recalculateChildrenCount(itemModel.parentId!);
    }

    return newId;
  }

  /// Creates multiple physical items in the inventory using a single bulk transaction.
  /// Returns a list of database-generated IDs corresponding to the input list order.
  @override
  Future<List<int>> createItemsBulk(List<InventoryItem> items) async {
    if (items.isEmpty) return [];

    final itemModels = <InventoryItemModel>[];
    final catalogIdsToFetch = <int>{};
    final collectionIdsToFetch = <int>{};
    final parentIdsToFetch = <int>{};

    for (final item in items) {
      if (item.id != null) {
        throw ArgumentError('Cannot create an item: id must be null.');
      }
      final model = item.toIsar();
      itemModels.add(model);

      if (model.catalogId != null) catalogIdsToFetch.add(model.catalogId!);
      if (model.collectionId != null) {
        collectionIdsToFetch.add(model.collectionId!);
      }
      if (model.parentId != null) parentIdsToFetch.add(model.parentId!);
    }

    // Pre-fetch related entities for denormalization and linking
    final catalogs = await _isar.catalogItemModels.getAll(
      catalogIdsToFetch.toList(),
    );
    final catalogMap = {
      for (var c in catalogs.whereType<CatalogItemModel>()) c.id: c,
    };

    final collections = await _isar.collectionNodeModels.getAll(
      collectionIdsToFetch.toList(),
    );
    final collectionMap = {
      for (var c in collections.whereType<CollectionNodeModel>()) c.id: c,
    };

    final parents = await _isar.inventoryItemModels.getAll(
      parentIdsToFetch.toList(),
    );
    final parentMap = {
      for (var p in parents.whereType<InventoryItemModel>()) p.id: p,
    };

    // Populate denormalized fields BEFORE saving
    for (final model in itemModels) {
      if (model.catalogId != null) {
        final cat = catalogMap[model.catalogId];
        if (cat != null) {
          model.catalogName = cat.name;
          model.catalogItemCode = cat.itemCode;
        }
      }
    }

    // Save the core models in a single batch
    final newIds = await _isar.inventoryItemModels.putAll(itemModels);

    // Now handle IsarLinks and parent graphs
    final parentIdsToRecalculate = <int>{};

    for (final model in itemModels) {
      if (model.catalogId != null) {
        model.catalogRef.value = catalogMap[model.catalogId];
        await model.catalogRef.save();
      }

      if (model.collectionId != null) {
        model.collectionRef.value = collectionMap[model.collectionId];
        await model.collectionRef.save();
      }

      if (model.parentId != null) {
        final parent = parentMap[model.parentId];
        if (parent == null) {
          throw StateError(
            'Cannot assign to parent: Parent item with ID ${model.parentId} does not exist.',
          );
        }
        parent.consistsOf.add(model);
        await parent.consistsOf.save();
        parentIdsToRecalculate.add(model.parentId!);
      }
    }

    // Update children counters for all affected parents
    for (final parentId in parentIdsToRecalculate) {
      await _recalculateChildrenCount(parentId);
    }

    return newIds;
  }

  // =================================================
  // READ
  // =================================================

  @override
  Future<List<InventoryItem>> getInventoryItems({
    required int offset,
    required int limit,
    InventoryFilter? filter,
    InventorySort? sort,
  }) async {
    // Filters
    final filteredQuery = _isar.inventoryItemModels
        .filter()
        // Tree navigation
        .optional(filter?.isRootNode == true, (q) => q.parentIdIsNull())
        .optional(filter?.isRootNode == false, (q) => q.parentIdIsNotNull())
        .optional(
          filter?.catalogId != null,
          (q) => q.catalogIdEqualTo(filter!.catalogId),
        )
        .optional(
          filter?.collectionId != null,
          (q) => q.collectionIdEqualTo(filter!.collectionId),
        )
        .optional(
          filter?.parentId != null,
          (q) => q.parentIdEqualTo(filter!.parentId),
        )
        // Status and completeness
        .optional(
          filter?.statuses != null && filter!.statuses!.isNotEmpty,
          (q) => q.anyOf(
            filter!.statuses!,
            (q, LifecycleStatus s) => q.statusEqualTo(s),
          ),
        )
        .optional(
          filter?.isComplete != null,
          (q) => q.isCompleteEqualTo(filter!.isComplete!),
        )
        // Prices
        .optional(
          filter?.minActualPurchasePrice != null ||
              filter?.maxActualPurchasePrice != null,
          (q) => q.actualPurchasePriceBetween(
            filter?.minActualPurchasePrice ?? 0,
            filter?.maxActualPurchasePrice ?? isarMaxInt,
          ),
        )
        .optional(
          filter?.minActualSellPrice != null ||
              filter?.maxActualSellPrice != null,
          (q) => q.actualSellPriceBetween(
            filter?.minActualSellPrice ?? 0,
            filter?.maxActualSellPrice ?? isarMaxInt,
          ),
        )
        // Dates
        .optional(
          filter?.minCreatedAt != null || filter?.maxCreatedAt != null,
          (q) => q.createdAtBetween(
            filter?.minCreatedAt ?? DateTime(2000),
            filter?.maxCreatedAt ?? DateTime(2100),
          ),
        )
        .optional(
          filter?.minUpdatedAt != null || filter?.maxUpdatedAt != null,
          (q) => q.updatedAtBetween(
            filter?.minUpdatedAt ?? DateTime(2000),
            filter?.maxUpdatedAt ?? DateTime(2100),
          ),
        )
        // Cross-filters via catalog link
        .optional(
          filter?.searchQuery != null ||
              filter?.tags != null ||
              filter?.hasPhoto != null ||
              filter?.isCatalogArchived != null,
          (q) => q.catalogRef(
            (c) => c
                .optional(
                  filter?.searchQuery != null &&
                      filter!.searchQuery!.isNotEmpty,
                  (q) => q.group(
                    (q) => q
                        .nameContains(
                          filter!.searchQuery!,
                          caseSensitive: false,
                        )
                        .or()
                        .itemCodeContains(
                          filter.searchQuery!,
                          caseSensitive: false,
                        ),
                  ),
                )
                .optional(
                  filter?.tags != null && filter!.tags!.isNotEmpty,
                  (q) => q.anyOf(
                    filter!.tags!,
                    (q, String t) => q.tagsElementEqualTo(t),
                  ),
                )
                .optional(
                  filter?.hasPhoto == true,
                  (q) => q.photoUrlIsNotNull().and().not().photoUrlEqualTo(''),
                )
                .optional(
                  filter?.isCatalogArchived != null,
                  (q) => q.isArchivedEqualTo(filter!.isCatalogArchived!),
                ),
          ),
        );

    // Sort
    final sortField = sort?.field ?? InventorySortField.createdAt;
    final isAsc = sort?.direction == InventorySortDirection.ascending;

    List<InventoryItemModel> models;

    switch (sortField) {
      case InventorySortField.createdAt:
        models =
            await (isAsc
                    ? filteredQuery.sortByCreatedAt()
                    : filteredQuery.sortByCreatedAtDesc())
                .offset(offset)
                .limit(limit)
                .findAll();
        break;
      case InventorySortField.updatedAt:
        models =
            await (isAsc
                    ? filteredQuery.sortByUpdatedAt()
                    : filteredQuery.sortByUpdatedAtDesc())
                .offset(offset)
                .limit(limit)
                .findAll();
        break;
      case InventorySortField.status:
        models =
            await (isAsc
                    ? filteredQuery.sortByStatus()
                    : filteredQuery.sortByStatusDesc())
                .offset(offset)
                .limit(limit)
                .findAll();
        break;
      case InventorySortField.quantity:
        models =
            await (isAsc
                    ? filteredQuery.sortByQuantity()
                    : filteredQuery.sortByQuantityDesc())
                .offset(offset)
                .limit(limit)
                .findAll();
        break;
      case InventorySortField.actualPurchasePrice:
        models =
            await (isAsc
                    ? filteredQuery.sortByActualPurchasePrice()
                    : filteredQuery.sortByActualPurchasePriceDesc())
                .offset(offset)
                .limit(limit)
                .findAll();
        break;
      case InventorySortField.actualSellPrice:
        models =
            await (isAsc
                    ? filteredQuery.sortByActualSellPrice()
                    : filteredQuery.sortByActualSellPriceDesc())
                .offset(offset)
                .limit(limit)
                .findAll();
        break;
      case InventorySortField.name:
        models =
            await (isAsc
                    ? filteredQuery.sortByCatalogName()
                    : filteredQuery.sortByCatalogNameDesc())
                .offset(offset)
                .limit(limit)
                .findAll();
        break;
      case InventorySortField.itemCode:
        models =
            await (isAsc
                    ? filteredQuery.sortByCatalogItemCode()
                    : filteredQuery.sortByCatalogItemCodeDesc())
                .offset(offset)
                .limit(limit)
                .findAll();
        break;
    }

    if (models.isEmpty) return [];

    // Bulk preloading
    final catalogIds = models
        .map((m) => m.catalogId)
        .whereType<int>()
        .toSet()
        .toList();

    final catalogModels = await _isar.catalogItemModels.getAll(catalogIds);

    final catalogMap = {
      for (final cat in catalogModels.whereType<CatalogItemModel>())
        cat.id: cat.toDomain(ignoreLinks: true),
    };

    // Map to domain
    return models.map((m) {
      return m.toDomain(
        ignoreLinks: true,
        preloadedCatalog: catalogMap[m.catalogId],
      );
    }).toList();
  }

  @override
  Future<InventoryItem?> getItemById(int id) async {
    final model = await _isar.inventoryItemModels.get(id);

    if (model == null) {
      return null;
    }

    CatalogItem? preloadedCatalog;

    // Preload CatalogItem
    if (model.catalogId != null) {
      final catalogModel = await _isar.catalogItemModels.get(model.catalogId!);
      if (catalogModel != null) {
        preloadedCatalog = catalogModel.toDomain(ignoreLinks: true);
      }
    }

    return model.toDomain(
      ignoreLinks: true,
      preloadedCatalog: preloadedCatalog,
    );
  }

  // =================================================
  // UPDATE
  // =================================================

  @override
  Future<void> updateItem(InventoryItem item) async {
    if (item.id == null) {
      throw ArgumentError('Cannot update an item: id must not be null.');
    }

    final existingModel = await _isar.inventoryItemModels.get(item.id!);

    if (existingModel == null) {
      throw Exception('Item with id ${item.id} not found in database.');
    }

    final oldParentId = existingModel.parentId;
    final newParentId = item.parentId;

    // Update basic attributes
    existingModel.isComplete = item.isComplete;
    existingModel.quantity = item.quantity;
    existingModel.status = item.status;
    existingModel.actualPurchasePrice = item.actualPurchasePrice;
    existingModel.actualSellPrice = item.actualSellPrice;
    existingModel.conditionNotes = item.conditionNotes;

    // Crucial for Extract/Move Use Cases
    existingModel.parentId = item.parentId;

    existingModel.updatedAt = DateTime.now();

    // Sync denormalized fields & Links
    if (existingModel.catalogId != item.catalogId) {
      existingModel.catalogId = item.catalogId;

      if (item.catalogId != null) {
        final catalogItem = await _isar.catalogItemModels.get(item.catalogId!);
        existingModel.catalogName = catalogItem?.name;
        existingModel.catalogItemCode = catalogItem?.itemCode;

        existingModel.catalogRef.value = catalogItem;
        await existingModel.catalogRef.save();
      } else {
        existingModel.catalogName = null;
        existingModel.catalogItemCode = null;

        existingModel.catalogRef.value = null;
        await existingModel.catalogRef.save();
      }
    }

    if (existingModel.collectionId != item.collectionId) {
      existingModel.collectionId = item.collectionId;

      if (item.collectionId != null) {
        final collectionNode = await _isar.collectionNodeModels.get(
          item.collectionId!,
        );
        existingModel.collectionRef.value = collectionNode;
        await existingModel.collectionRef.save();
      } else {
        existingModel.collectionRef.value = null;
        await existingModel.collectionRef.save();
      }
    }

    // Save model
    await _isar.inventoryItemModels.put(existingModel);

    // Recalculate counters if the item was moved to a different parent
    if (oldParentId != newParentId) {
      if (oldParentId != null) await _recalculateChildrenCount(oldParentId);
      if (newParentId != null) await _recalculateChildrenCount(newParentId);
    }
  }

  @override
  Future<void> updateItemsBulk(List<InventoryItem> items) async {
    if (items.isEmpty) return;

    final ids = items.map((item) {
      if (item.id == null) {
        throw ArgumentError('Cannot update an item: id must not be null.');
      }
      return item.id!;
    }).toList();

    final existingModels = await _isar.inventoryItemModels.getAll(ids);
    final modelsToUpdate = <InventoryItemModel>[];

    // Keep track of parents that need their children count updated
    final parentIdsToRecalculate = <int>{};

    for (int i = 0; i < items.length; i++) {
      final item = items[i];
      final existingModel = existingModels[i];

      if (existingModel == null) {
        throw Exception('Item with id ${item.id} not found in database.');
      }

      final oldParentId = existingModel.parentId;
      final newParentId = item.parentId;

      if (oldParentId != newParentId) {
        if (oldParentId != null) parentIdsToRecalculate.add(oldParentId);
        if (newParentId != null) parentIdsToRecalculate.add(newParentId);
      }

      // Update basic attributes
      existingModel.isComplete = item.isComplete;
      existingModel.quantity = item.quantity;
      existingModel.status = item.status;
      existingModel.actualPurchasePrice = item.actualPurchasePrice;
      existingModel.actualSellPrice = item.actualSellPrice;
      existingModel.conditionNotes = item.conditionNotes;
      existingModel.parentId = item.parentId;
      existingModel.updatedAt = DateTime.now();

      // Update denormalized strings
      existingModel.catalogName = item.catalogName;
      existingModel.catalogItemCode = item.catalogItemCode;

      // Sync Links ONLY if foreign keys changed
      if (existingModel.catalogId != item.catalogId) {
        existingModel.catalogId = item.catalogId;

        if (item.catalogId != null) {
          final catalogItem = await _isar.catalogItemModels.get(
            item.catalogId!,
          );
          existingModel.catalogRef.value = catalogItem;
        } else {
          existingModel.catalogRef.value = null;
        }
        await existingModel.catalogRef.save();
      }

      if (existingModel.collectionId != item.collectionId) {
        existingModel.collectionId = item.collectionId;

        if (item.collectionId != null) {
          final collectionNode = await _isar.collectionNodeModels.get(
            item.collectionId!,
          );
          existingModel.collectionRef.value = collectionNode;
        } else {
          existingModel.collectionRef.value = null;
        }
        await existingModel.collectionRef.save();
      }

      modelsToUpdate.add(existingModel);
    }

    // Save all fields in one batch
    await _isar.inventoryItemModels.putAll(modelsToUpdate);

    // Recalculate counters for all affected parents
    for (final parentId in parentIdsToRecalculate) {
      await _recalculateChildrenCount(parentId);
    }
  }

  // =================================================
  // DELETE
  // =================================================

  @override
  Future<void> deleteItems(List<int> ids) async {
    if (ids.isEmpty) return;

    final itemsToDelete = (await _isar.inventoryItemModels.getAll(
      ids,
    )).whereType<InventoryItemModel>().toList();

    if (itemsToDelete.isEmpty) return;

    // Only recalculate parents that survive the deletion process
    final parentIdsToRecalculate = itemsToDelete
        .map((item) => item.parentId)
        .whereType<int>()
        .where((parentId) => !ids.contains(parentId))
        .toSet();

    // Database-level referential integrity: Unlink orphaned children
    final orphanedChildren = await _isar.inventoryItemModels
        .filter()
        .anyOf(ids, (q, int id) => q.parentIdEqualTo(id))
        .findAll();

    if (orphanedChildren.isNotEmpty) {
      for (final child in orphanedChildren) {
        child.parentId = null;
      }
      await _isar.inventoryItemModels.putAll(orphanedChildren);
    }

    // Delete actual objects
    await _isar.inventoryItemModels.deleteAll(ids);

    // Recalculate counters for the parents that just lost children
    for (final parentId in parentIdsToRecalculate) {
      await _recalculateChildrenCount(parentId);
    }
  }

  // =================================================
  // Helpers
  // =================================================

  /// Recalculates the childrenCount for a specific parent inventory item.
  Future<void> _recalculateChildrenCount(int parentId) async {
    final parentModel = await _isar.inventoryItemModels.get(parentId);
    if (parentModel == null) return;

    // Count physical children currently assigned to this parent
    final count = await _isar.inventoryItemModels
        .filter()
        .parentIdEqualTo(parentId)
        .count();

    if (parentModel.childrenCount != count) {
      parentModel.childrenCount = count;
      await _isar.inventoryItemModels.put(parentModel);
    }
  }

  // =================================================
  // VALIDATION / CHECKS
  // =================================================

  @override
  Future<bool> hasChildWithStatus(int parentId) async {
    final count = await _isar.inventoryItemModels
        .filter()
        .parentIdEqualTo(parentId)
        .statusIsNotNull()
        .count();

    return count > 0;
  }

  @override
  Future<bool> hasDefinedStatus(int itemId) async {
    final count = await _isar.inventoryItemModels
        .filter()
        .idEqualTo(itemId)
        .statusIsNotNull()
        .count();

    return count > 0;
  }
}
