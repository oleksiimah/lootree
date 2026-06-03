import 'package:isar_community/isar.dart';
import 'package:lootree/data/mappers/catalog_mapper.dart';
import 'package:lootree/data/models/catalog_item_model.dart';
import 'package:lootree/data/models/collection_node_model.dart';
import 'package:lootree/data/models/inventory_item_model.dart';
import 'package:lootree/domain/entities/catalog_item.dart';
import 'package:lootree/domain/entities/enums.dart';
import 'package:lootree/domain/entities/inventory_item.dart';
import 'package:lootree/domain/repositories/inventory_repository.dart';
import '../../data/mappers/inventory_mapper.dart';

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

    return await _isar.writeTxn(() async {
      CatalogItemModel? catalogItem;

      if (itemModel.catalogId != null) {
        catalogItem = await _isar.catalogItemModels.get(itemModel.catalogId!);
        if (catalogItem != null) {
          itemModel.catalogName = catalogItem.name;
          itemModel.catalogItemCode = catalogItem.itemCode;
        }
      }

      final newId = await _isar.inventoryItemModels.put(itemModel);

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
        parent.childrenCount += 1;
        await _isar.inventoryItemModels.put(parent);

        parent.consistsOf.add(itemModel);
        await parent.consistsOf.save();
      }

      return newId;
    });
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
    return await _isar.txn(() async {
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
                            filter!.searchQuery!,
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
                    (q) =>
                        q.photoUrlIsNotNull().and().not().photoUrlEqualTo(''),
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

      // Local function to sort and execute
      Future<List<InventoryItemModel>> executeSorted(dynamic q) {
        return q.offset(offset).limit(limit).findAll();
      }

      List<InventoryItemModel> models;

      switch (sortField) {
        case InventorySortField.createdAt:
          models = await executeSorted(
            isAsc
                ? filteredQuery.sortByCreatedAt()
                : filteredQuery.sortByCreatedAtDesc(),
          );
          break;
        case InventorySortField.updatedAt:
          models = await executeSorted(
            isAsc
                ? filteredQuery.sortByUpdatedAt()
                : filteredQuery.sortByUpdatedAtDesc(),
          );
          break;
        case InventorySortField.status:
          models = await executeSorted(
            isAsc
                ? filteredQuery.sortByStatus()
                : filteredQuery.sortByStatusDesc(),
          );
          break;
        case InventorySortField.quantity:
          models = await executeSorted(
            isAsc
                ? filteredQuery.sortByQuantity()
                : filteredQuery.sortByQuantityDesc(),
          );
          break;
        case InventorySortField.actualPurchasePrice:
          models = await executeSorted(
            isAsc
                ? filteredQuery.sortByActualPurchasePrice()
                : filteredQuery.sortByActualPurchasePriceDesc(),
          );
          break;
        case InventorySortField.actualSellPrice:
          models = await executeSorted(
            isAsc
                ? filteredQuery.sortByActualSellPrice()
                : filteredQuery.sortByActualSellPriceDesc(),
          );
          break;
        case InventorySortField.name:
          models = await executeSorted(
            isAsc
                ? filteredQuery.sortByCatalogName()
                : filteredQuery.sortByCatalogNameDesc(),
          );
          break;
        case InventorySortField.itemCode:
          models = await executeSorted(
            isAsc
                ? filteredQuery.sortByCatalogItemCode()
                : filteredQuery.sortByCatalogItemCodeDesc(),
          );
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

      // 4. Map to domain
      return models.map((m) {
        return m.toDomain(
          ignoreLinks: true,
          preloadedCatalog: catalogMap[m.catalogId],
        );
      }).toList();
    });
  }

  @override
  Future<InventoryItem?> getItemById(int id) async {
    return await _isar.txn(() async {
      final model = await _isar.inventoryItemModels.get(id);

      if (model == null) {
        return null;
      }

      CatalogItem? preloadedCatalog;

      // Preload CatalogItem
      if (model.catalogId != null) {
        final catalogModel = await _isar.catalogItemModels.get(
          model.catalogId!,
        );
        if (catalogModel != null) {
          preloadedCatalog = catalogModel.toDomain(ignoreLinks: true);
        }
      }

      return model.toDomain(
        ignoreLinks: true,
        preloadedCatalog: preloadedCatalog,
      );
    });
  }

  // =================================================
  // UPDATE
  // =================================================

  @override
  Future<void> updateItem(InventoryItem item) async {
    if (item.id == null) {
      throw ArgumentError('Cannot update an item: id must not be null.');
    }

    await _isar.writeTxn(() async {
      final existingModel = await _isar.inventoryItemModels.get(item.id!);

      if (existingModel == null) {
        throw Exception('Item with id ${item.id} not found in database.');
      }

      // Update attributes separately
      existingModel.isComplete = item.isComplete;
      existingModel.quantity = item.quantity;
      existingModel.status = item.status;
      existingModel.actualPurchasePrice = item.actualPurchasePrice;
      existingModel.actualSellPrice = item.actualSellPrice;
      existingModel.conditionNotes = item.conditionNotes;

      existingModel.updatedAt = DateTime.now();
      existingModel.collectionId = item.collectionId;

      // sync denormalized fields
      if (existingModel.catalogId != item.catalogId) {
        existingModel.catalogId = item.catalogId;

        if (item.catalogId != null) {
          final catalogItem = await _isar.catalogItemModels.get(
            item.catalogId!,
          );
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

      await _isar.inventoryItemModels.put(existingModel);
    });
  }

  @override
  Future<void> deleteItems(List<int> ids) async {
    if (ids.isEmpty) return;

    await _isar.writeTxn(() async {
      // Get items to be deleted to identify parents
      final itemsToDelete = (await _isar.inventoryItemModels.getAll(
        ids,
      )).whereType<InventoryItemModel>().toList();

      if (itemsToDelete.isEmpty) return;

      // Collect unique parent IDs that will survive
      final parentIdsToRecalculate = itemsToDelete
          .map((item) => item.parentId)
          .whereType<int>()
          .where(
            (parentId) => !ids.contains(parentId),
          ) // Ignore parents that are also being deleted
          .toSet();

      // Unlink children of the deleted items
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

      // Delete the actual items
      await _isar.inventoryItemModels.deleteAll(ids);

      // Recalculate childrenCount for surviving parents
      for (final parentId in parentIdsToRecalculate) {
        final parent = await _isar.inventoryItemModels.get(parentId);

        if (parent != null) {
          final newCount = await _isar.inventoryItemModels
              .filter()
              .parentIdEqualTo(parentId)
              .count();

          parent.childrenCount = newCount;
          await _isar.inventoryItemModels.put(parent);
        }
      }
    });
  }

  // =================================================
  // RELATIONSHIPS
  // =================================================

  @override
  Future<void> assignToParent({
    required int childId,
    required int parentId,
  }) async {
    // Safety
    if (childId == parentId) {
      throw ArgumentError('An item cannot be its own parent.');
    }

    await _isar.writeTxn(() async {
      final hasCycle = await _hasCircularDependency(parentId, childId);
      if (hasCycle) {
        throw StateError(
          'Cannot assign item: it would create a circular dependency.',
        );
      }

      final child = await _isar.inventoryItemModels.get(childId);
      final parent = await _isar.inventoryItemModels.get(parentId);

      if (child == null || parent == null) {
        throw Exception('Child or Parent item not found in DB.');
      }

      if (child.parentId == parentId) return;

      final oldParentId = child.parentId;

      child.parentId = parentId;
      await _isar.inventoryItemModels.put(child);

      // Remove from old parent
      if (oldParentId != null) {
        final oldParent = await _isar.inventoryItemModels.get(oldParentId);
        if (oldParent != null) {
          oldParent.consistsOf.remove(child);
          await oldParent.consistsOf.save();
        }
      }

      // Add to new parent
      parent.consistsOf.add(child);
      await parent.consistsOf.save();

      // Recalculate old and new parent children
      await _recalculateChildrenCount(parentId);
      if (oldParentId != null) {
        await _recalculateChildrenCount(oldParentId);
      }
    });
  }

  @override
  Future<void> removeFromParent(int childId) async {
    await _isar.writeTxn(() async {
      final child = await _isar.inventoryItemModels.get(childId);

      if (child == null || child.parentId == null) {
        return;
      }

      final oldParentId = child.parentId!;

      child.parentId = null;
      await _isar.inventoryItemModels.put(child);

      final oldParent = await _isar.inventoryItemModels.get(oldParentId);
      if (oldParent != null) {
        oldParent.consistsOf.remove(child);
        await oldParent.consistsOf.save();
      }

      // Recalculate children for its parent
      await _recalculateChildrenCount(oldParentId);
    });
  }

  // =================================================
  // HELPERS
  // =================================================

  /// Private method for safely recalculating the number of children.
  /// Called inside transactions.
  Future<void> _recalculateChildrenCount(int parentId) async {
    final parent = await _isar.inventoryItemModels.get(parentId);
    if (parent != null) {
      final count = await _isar.inventoryItemModels
          .filter()
          .parentIdEqualTo(parentId)
          .count();

      parent.childrenCount = count;
      await _isar.inventoryItemModels.put(parent);
    }
  }

  /// Checks whether adding [targetChildId] to [targetParentId]
  /// will not result in a cyclic dependency (Breadth-First Search - BFS).
  Future<bool> _hasCircularDependency(
    int targetParentId,
    int targetChildId,
  ) async {
    if (targetParentId == targetChildId) return true;

    // Go UP from targetParentId. If we encounter targetChildId,
    // targetParentId is already inside targetChildId, and a loop will result.
    int? currentId = targetParentId;

    while (currentId != null) {
      if (currentId == targetChildId) {
        return true;
      }

      final currentItem = await _isar.inventoryItemModels.get(currentId);

      if (currentItem == null) {
        break;
      }

      currentId = currentItem.parentId;
    }

    return false;
  }
}
