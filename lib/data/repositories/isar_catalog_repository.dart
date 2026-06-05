import 'dart:collection';

import 'package:isar_community/isar.dart';
import 'package:lootree/data/models/local/catalog_composition_model.dart';
import 'package:lootree/data/models/local/collection_node_model.dart';
import 'package:lootree/data/models/local/inventory_item_model.dart';
import 'package:lootree/domain/entities/local/catalog_composition.dart';
import 'package:lootree/domain/entities/local/enums.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../../domain/entities/local/catalog_item.dart';
import '../models/local/catalog_item_model.dart';
import '../mappers/local/catalog_mapper.dart';

const int isarMaxInt = 9223372036854775807;

class IsarCatalogRepository implements CatalogRepository {
  final Isar _isar;

  const IsarCatalogRepository(this._isar);

  // ==========================================
  // CREATE
  // ==========================================

  @override
  Future<int> createItem(CatalogItem item) async {
    if (item.id != null) {
      throw ArgumentError('Cannot create an item: id must be null.');
    }

    final itemModel = item.toIsar();

    return await _isar.writeTxn(() async {
      return await _isar.catalogItemModels.put(itemModel);
    });
  }

  // =================================================
  // READ
  // =================================================

  @override
  Future<List<CatalogItem>> getCatalogItems({
    required int offset,
    required int limit,
    CatalogFilter? filter,
    CatalogSort? sort,
  }) async {
    return await _isar.txn(() async {
      // Filters
      final filteredQuery = _isar.catalogItemModels
          .filter()
          // Search query
          .optional(
            filter?.searchQuery != null && filter!.searchQuery!.isNotEmpty,
            (q) => q.group(
              (q) => q
                  .nameContains(filter!.searchQuery!, caseSensitive: false)
                  .or()
                  .itemCodeContains(filter.searchQuery!, caseSensitive: false),
            ),
          )
          // Tags and Sources
          .optional(
            filter?.tags != null && filter!.tags!.isNotEmpty,
            (q) => q.anyOf(
              filter!.tags!,
              (q, String tag) => q.tagsElementEqualTo(tag),
            ),
          )
          .optional(
            filter?.sourceTypes != null && filter!.sourceTypes!.isNotEmpty,
            (q) => q.anyOf(
              filter!.sourceTypes!,
              (q, SourceType type) => q.sourceTypeEqualTo(type),
            ),
          )
          // Photo
          .optional(
            filter?.hasPhoto == true,
            (q) => q.photoUrlIsNotNull().and().not().photoUrlEqualTo(''),
          )
          .optional(
            filter?.hasPhoto == false,
            (q) => q.group((q) => q.photoUrlIsNull().or().photoUrlEqualTo('')),
          )
          // Archive
          .isArchivedEqualTo(filter?.isArchived ?? false)
          // All childern of parentId
          .optional(
            filter?.parentId != null,
            (q) => q.partOf(
              (q) => q.parent((p) => p.idEqualTo(filter!.parentId!)),
            ),
          )
          // All parents of childId
          .optional(
            filter?.childId != null,
            (q) => q.consistsOf(
              (q) => q.child((c) => c.idEqualTo(filter!.childId!)),
            ),
          )
          // Prices
          .optional(
            filter?.minNewPrice != null || filter?.maxNewPrice != null,
            (q) => q.newPriceBetween(
              filter?.minNewPrice ?? 0,
              filter?.maxNewPrice ?? isarMaxInt,
            ),
          )
          .optional(
            filter?.minUsedPrice != null || filter?.maxUsedPrice != null,
            (q) => q.usedPriceBetween(
              filter?.minUsedPrice ?? 0,
              filter?.maxUsedPrice ?? isarMaxInt,
            ),
          )
          .optional(
            filter?.minDefaultPurchasePrice != null ||
                filter?.maxDefaultPurchasePrice != null,
            (q) => q.defaultPurchasePriceBetween(
              filter?.minDefaultPurchasePrice ?? 0,
              filter?.maxDefaultPurchasePrice ?? isarMaxInt,
            ),
          )
          .optional(
            filter?.minDefaultSellPrice != null ||
                filter?.maxDefaultSellPrice != null,
            (q) => q.defaultSellPriceBetween(
              filter?.minDefaultSellPrice ?? 0,
              filter?.maxDefaultSellPrice ?? isarMaxInt,
            ),
          )
          // Date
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
          );

      // Sort parameters
      final sortField = sort?.field ?? CatalogSortField.createdAt;
      final isAsc = sort?.direction == SortDirection.ascending;

      // Local function to sort and execute query
      Future<List<CatalogItemModel>> executeSorted(dynamic q) {
        return q.offset(offset).limit(limit).findAll();
      }

      List<CatalogItemModel> models;

      // Sort
      switch (sortField) {
        case CatalogSortField.name:
          models = await executeSorted(
            isAsc ? filteredQuery.sortByName() : filteredQuery.sortByNameDesc(),
          );
          break;
        case CatalogSortField.itemCode:
          models = await executeSorted(
            isAsc
                ? filteredQuery.sortByItemCode()
                : filteredQuery.sortByItemCodeDesc(),
          );
          break;
        case CatalogSortField.createdAt:
          models = await executeSorted(
            isAsc
                ? filteredQuery.sortByCreatedAt()
                : filteredQuery.sortByCreatedAtDesc(),
          );
          break;
        case CatalogSortField.updatedAt:
          models = await executeSorted(
            isAsc
                ? filteredQuery.sortByUpdatedAt()
                : filteredQuery.sortByUpdatedAtDesc(),
          );
          break;
        case CatalogSortField.newPrice:
          models = await executeSorted(
            isAsc
                ? filteredQuery.sortByNewPrice()
                : filteredQuery.sortByNewPriceDesc(),
          );
          break;
        case CatalogSortField.usedPrice:
          models = await executeSorted(
            isAsc
                ? filteredQuery.sortByUsedPrice()
                : filteredQuery.sortByUsedPriceDesc(),
          );
          break;
        case CatalogSortField.defaultPurchasePrice:
          models = await executeSorted(
            isAsc
                ? filteredQuery.sortByDefaultPurchasePrice()
                : filteredQuery.sortByDefaultPurchasePriceDesc(),
          );
          break;
        case CatalogSortField.defaultSellPrice:
          models = await executeSorted(
            isAsc
                ? filteredQuery.sortByDefaultSellPrice()
                : filteredQuery.sortByDefaultSellPriceDesc(),
          );
          break;
        case CatalogSortField.totalInventoryCount:
          models = await executeSorted(
            isAsc
                ? filteredQuery.sortByTotalInventoryCount()
                : filteredQuery.sortByTotalInventoryCountDesc(),
          );
          break;
        case CatalogSortField.uniqueCollectionCount:
          models = await executeSorted(
            isAsc
                ? filteredQuery.sortByUniqueCollectionCount()
                : filteredQuery.sortByUniqueCollectionCountDesc(),
          );
          break;
        case CatalogSortField.totalCollectionCount:
          models = await executeSorted(
            isAsc
                ? filteredQuery.sortByTotalCollectionCount()
                : filteredQuery.sortByTotalCollectionCountDesc(),
          );
          break;
        case CatalogSortField.uniqueChildrenCount:
          models = await executeSorted(
            isAsc
                ? filteredQuery.sortByUniqueChildrenCount()
                : filteredQuery.sortByUniqueChildrenCountDesc(),
          );
          break;
        case CatalogSortField.totalChildrenCount:
          models = await executeSorted(
            isAsc
                ? filteredQuery.sortByTotalChildrenCount()
                : filteredQuery.sortByTotalChildrenCountDesc(),
          );
          break;
        case CatalogSortField.totalParentCount:
          models = await executeSorted(
            isAsc
                ? filteredQuery.sortByTotalParentCount()
                : filteredQuery.sortByTotalParentCountDesc(),
          );
          break;
      }

      return models.map((m) => m.toDomain(ignoreLinks: true)).toList();
    });
  }

  @override
  Future<CatalogItem?> getItemById(int id) async {
    final model = await _isar.catalogItemModels.get(id);

    if (model == null) {
      return null;
    }

    return model.toDomain(ignoreLinks: true);
  }

  @override
  Future<CatalogItem?> getItemByApiQuery(String apiQuery) async {
    if (apiQuery.trim().isEmpty) {
      return null;
    }

    final model = await _isar.catalogItemModels
        .filter()
        .apiQueryEqualTo(apiQuery)
        .findFirst();

    if (model == null) {
      return null;
    }

    return model.toDomain(ignoreLinks: true);
  }

  // =================================================
  // UPDATE (Items)
  // =================================================

  @override
  Future<void> updateItem(CatalogItem item) async {
    if (item.id == null) {
      throw ArgumentError('Cannot update an item: id must not be null.');
    }

    await _isar.writeTxn(() async {
      final existingModel = await _isar.catalogItemModels.get(item.id!);

      if (existingModel == null) {
        throw Exception('Item with id ${item.id} not found in database.');
      }

      // Update attributes
      existingModel.name = item.name;
      existingModel.tags = List.from(item.tags);
      existingModel.itemCode = item.itemCode;
      existingModel.sourceType = item.sourceType;
      existingModel.apiQuery = item.apiQuery;
      existingModel.photoUrl = item.photoUrl;
      existingModel.newPrice = item.newPrice;
      existingModel.usedPrice = item.usedPrice;
      existingModel.defaultPurchasePrice = item.defaultPurchasePrice;
      existingModel.defaultSellPrice = item.defaultSellPrice;
      existingModel.isArchived = item.isArchived;

      existingModel.updatedAt = DateTime.now();

      await _isar.catalogItemModels.put(existingModel);

      // Cascade inventory update
      final linkedInventory = await _isar.inventoryItemModels
          .filter()
          .catalogIdEqualTo(item.id)
          .findAll();

      if (linkedInventory.isNotEmpty) {
        for (final inv in linkedInventory) {
          inv.catalogName = item.name;
          inv.catalogItemCode = item.itemCode;
        }
        await _isar.inventoryItemModels.putAll(linkedInventory);
      }

      // Cascade collection update
      final linkedCollections = await _isar.collectionNodeModels
          .filter()
          .catalogIdEqualTo(item.id)
          .findAll();

      if (linkedCollections.isNotEmpty) {
        for (final col in linkedCollections) {
          col.cachedItemCode = item.itemCode;
          col.cachedPhotoUrl = item.photoUrl;
          col.cachedNewPrice = item.newPrice;
          col.cachedUsedPrice = item.usedPrice;
        }
        await _isar.collectionNodeModels.putAll(linkedCollections);
      }
    });
  }

  @override
  Future<void> updateItemsBulk(List<CatalogItem> items) async {
    if (items.isEmpty) return;

    final ids = items.map((item) {
      if (item.id == null) {
        throw ArgumentError('Cannot update an item: id must not be null.');
      }
      return item.id!;
    }).toList();

    await _isar.writeTxn(() async {
      final existingModels = await _isar.catalogItemModels.getAll(ids);
      final modelsToUpdate = <CatalogItemModel>[];

      final allLinkedInventory = <InventoryItemModel>[];
      final allLinkedCollections = <CollectionNodeModel>[];

      for (int i = 0; i < items.length; i++) {
        final item = items[i];
        final existingModel = existingModels[i];

        if (existingModel == null) {
          throw Exception('Item with id ${item.id} not found in database.');
        }

        // Update of attributes
        existingModel.name = item.name;
        existingModel.tags = List.from(item.tags);
        existingModel.itemCode = item.itemCode;
        existingModel.sourceType = item.sourceType;
        existingModel.apiQuery = item.apiQuery;
        existingModel.photoUrl = item.photoUrl;
        existingModel.newPrice = item.newPrice;
        existingModel.usedPrice = item.usedPrice;
        existingModel.defaultPurchasePrice = item.defaultPurchasePrice;
        existingModel.defaultSellPrice = item.defaultSellPrice;
        existingModel.isArchived = item.isArchived;

        existingModel.updatedAt = DateTime.now();
        modelsToUpdate.add(existingModel);

        // Inventory
        final linkedInv = await _isar.inventoryItemModels
            .filter()
            .catalogIdEqualTo(item.id)
            .findAll();

        for (final inv in linkedInv) {
          inv.catalogName = item.name;
          inv.catalogItemCode = item.itemCode;
          allLinkedInventory.add(inv);
        }

        // Collection
        final linkedCol = await _isar.collectionNodeModels
            .filter()
            .catalogIdEqualTo(item.id)
            .findAll();

        for (final col in linkedCol) {
          col.cachedItemCode = item.itemCode;
          col.cachedPhotoUrl = item.photoUrl;
          col.cachedNewPrice = item.newPrice;
          col.cachedUsedPrice = item.usedPrice;
          allLinkedCollections.add(col);
        }
      }

      await _isar.catalogItemModels.putAll(modelsToUpdate);

      if (allLinkedInventory.isNotEmpty) {
        await _isar.inventoryItemModels.putAll(allLinkedInventory);
      }

      if (allLinkedCollections.isNotEmpty) {
        await _isar.collectionNodeModels.putAll(allLinkedCollections);
      }
    });
  }

  // =================================================
  // DELETE
  // =================================================

  @override
  Future<void> deleteItems(List<int> ids) async {
    if (ids.isEmpty) return;

    await _isar.writeTxn(() async {
      // Check collection nodes
      final nodesCount = await _isar.collectionNodeModels
          .filter()
          .catalogRef((q) => q.anyOf(ids, (q, int id) => q.idEqualTo(id)))
          .count();

      if (nodesCount > 0) {
        throw Exception(
          'Unable to delete: items are still in use on $nodesCount nodes in the collection.',
        );
      }

      // Check inventory items
      final inventoryCount = await _isar.inventoryItemModels
          .filter()
          .catalogRef((q) => q.anyOf(ids, (q, int id) => q.idEqualTo(id)))
          .count();

      if (inventoryCount > 0) {
        throw Exception(
          'Unable to delete: $inventoryCount inventory items still refer to these items.',
        );
      }

      // Delete compositions to catalog items
      final compositionsToDelete = await _isar.catalogCompositionModels
          .filter()
          .anyOf(ids, (q, int id) => q.parentIdEqualTo(id))
          .or()
          .anyOf(ids, (q, int id) => q.childIdEqualTo(id))
          .findAll();

      final relatedIdsToRecalculate = <int>{};
      final compositionIdsToDelete = <int>[];

      if (compositionsToDelete.isNotEmpty) {
        for (final comp in compositionsToDelete) {
          compositionIdsToDelete.add(comp.id);

          // add connected objects for recalculation
          if (!ids.contains(comp.parentId)) {
            relatedIdsToRecalculate.add(comp.parentId);
          }
          if (!ids.contains(comp.childId)) {
            relatedIdsToRecalculate.add(comp.childId);
          }
        }

        // Delete compositions
        await _isar.catalogCompositionModels.deleteAll(compositionIdsToDelete);
      }

      // Delete items
      await _isar.catalogItemModels.deleteAll(ids);

      // Recalculate connected items
      for (final relatedId in relatedIdsToRecalculate) {
        await _recalculateCounters(relatedId);
      }
    });
  }

  // =================================================
  // Compositions / Relationships
  // =================================================

  @override
  Future<List<CatalogComposition>> getCompositions({
    required int itemId,
    required bool asParent,
    required int offset,
    required int limit,
    CatalogFilter? filter,
    CatalogSort? sort,
  }) async {
    return await _isar.txn(() async {
      // Query CatalogItemModels directly
      // Filter by relationship
      final query = _isar.catalogItemModels
          .filter()
          .optional(
            asParent,
            (q) => q.partOf((q) => q.parent((p) => p.idEqualTo(itemId))),
          )
          .optional(
            !asParent,
            (q) => q.consistsOf((q) => q.child((c) => c.idEqualTo(itemId))),
          )
          // Search query
          .optional(
            filter?.searchQuery != null && filter!.searchQuery!.isNotEmpty,
            (q) => q.group(
              (q) => q
                  .nameContains(filter!.searchQuery!, caseSensitive: false)
                  .or()
                  .itemCodeContains(filter.searchQuery!, caseSensitive: false),
            ),
          )
          // Tags and Sources
          .optional(
            filter?.tags != null && filter!.tags!.isNotEmpty,
            (q) => q.anyOf(
              filter!.tags!,
              (q, String tag) => q.tagsElementEqualTo(tag),
            ),
          )
          .optional(
            filter?.sourceTypes != null && filter!.sourceTypes!.isNotEmpty,
            (q) => q.anyOf(
              filter!.sourceTypes!,
              (q, SourceType type) => q.sourceTypeEqualTo(type),
            ),
          )
          // Photo
          .optional(
            filter?.hasPhoto == true,
            (q) => q.photoUrlIsNotNull().and().not().photoUrlEqualTo(''),
          )
          .optional(
            filter?.hasPhoto == false,
            (q) => q.group((q) => q.photoUrlIsNull().or().photoUrlEqualTo('')),
          )
          // Archive
          .isArchivedEqualTo(filter?.isArchived ?? false)
          // Prices
          .optional(
            filter?.minNewPrice != null,
            (q) => q.newPriceGreaterThan(filter!.minNewPrice! - 1),
          )
          .optional(
            filter?.maxNewPrice != null,
            (q) => q.newPriceLessThan(filter!.maxNewPrice! + 1),
          )
          .optional(
            filter?.minUsedPrice != null,
            (q) => q.usedPriceGreaterThan(filter!.minUsedPrice! - 1),
          )
          .optional(
            filter?.maxUsedPrice != null,
            (q) => q.usedPriceLessThan(filter!.maxUsedPrice! + 1),
          )
          .optional(
            filter?.minDefaultPurchasePrice != null,
            (q) => q.defaultPurchasePriceGreaterThan(
              filter!.minDefaultPurchasePrice! - 1,
            ),
          )
          .optional(
            filter?.maxDefaultPurchasePrice != null,
            (q) => q.defaultPurchasePriceLessThan(
              filter!.maxDefaultPurchasePrice! + 1,
            ),
          )
          .optional(
            filter?.minDefaultSellPrice != null,
            (q) =>
                q.defaultSellPriceGreaterThan(filter!.minDefaultSellPrice! - 1),
          )
          .optional(
            filter?.maxDefaultSellPrice != null,
            (q) => q.defaultSellPriceLessThan(filter!.maxDefaultSellPrice! + 1),
          )
          // Date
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
          );

      // Apply sorting parameters
      final sortField = sort?.field ?? CatalogSortField.createdAt;
      final isAsc = sort?.direction == SortDirection.ascending;

      // Local function to apply pagination and execute the query
      Future<List<CatalogItemModel>> executeSorted(dynamic q) {
        return q.offset(offset).limit(limit).findAll();
      }

      List<CatalogItemModel> itemModels;

      switch (sortField) {
        case CatalogSortField.name:
          itemModels = await executeSorted(
            isAsc ? query.sortByName() : query.sortByNameDesc(),
          );
          break;
        case CatalogSortField.itemCode:
          itemModels = await executeSorted(
            isAsc ? query.sortByItemCode() : query.sortByItemCodeDesc(),
          );
          break;
        case CatalogSortField.createdAt:
          itemModels = await executeSorted(
            isAsc ? query.sortByCreatedAt() : query.sortByCreatedAtDesc(),
          );
          break;
        case CatalogSortField.updatedAt:
          itemModels = await executeSorted(
            isAsc ? query.sortByUpdatedAt() : query.sortByUpdatedAtDesc(),
          );
          break;
        case CatalogSortField.newPrice:
          itemModels = await executeSorted(
            isAsc ? query.sortByNewPrice() : query.sortByNewPriceDesc(),
          );
          break;
        case CatalogSortField.usedPrice:
          itemModels = await executeSorted(
            isAsc ? query.sortByUsedPrice() : query.sortByUsedPriceDesc(),
          );
          break;
        case CatalogSortField.defaultPurchasePrice:
          itemModels = await executeSorted(
            isAsc
                ? query.sortByDefaultPurchasePrice()
                : query.sortByDefaultPurchasePriceDesc(),
          );
          break;
        case CatalogSortField.defaultSellPrice:
          itemModels = await executeSorted(
            isAsc
                ? query.sortByDefaultSellPrice()
                : query.sortByDefaultSellPriceDesc(),
          );
          break;
        case CatalogSortField.totalInventoryCount:
          itemModels = await executeSorted(
            isAsc
                ? query.sortByTotalInventoryCount()
                : query.sortByTotalInventoryCountDesc(),
          );
          break;
        case CatalogSortField.uniqueCollectionCount:
          itemModels = await executeSorted(
            isAsc
                ? query.sortByUniqueCollectionCount()
                : query.sortByUniqueCollectionCountDesc(),
          );
          break;
        case CatalogSortField.totalCollectionCount:
          itemModels = await executeSorted(
            isAsc
                ? query.sortByTotalCollectionCount()
                : query.sortByTotalCollectionCountDesc(),
          );
          break;
        case CatalogSortField.uniqueChildrenCount:
          itemModels = await executeSorted(
            isAsc
                ? query.sortByUniqueChildrenCount()
                : query.sortByUniqueChildrenCountDesc(),
          );
          break;
        case CatalogSortField.totalChildrenCount:
          itemModels = await executeSorted(
            isAsc
                ? query.sortByTotalChildrenCount()
                : query.sortByTotalChildrenCountDesc(),
          );
          break;
        case CatalogSortField.totalParentCount:
          itemModels = await executeSorted(
            isAsc
                ? query.sortByTotalParentCount()
                : query.sortByTotalParentCountDesc(),
          );
          break;
      }
      if (itemModels.isEmpty) {
        return [];
      }

      // One query to compositions
      final itemIds = itemModels.map((m) => m.id).toList();
      final compModels = await _isar.catalogCompositionModels
          .filter()
          .optional(
            asParent,
            (q) => q
                .parentIdEqualTo(itemId)
                .and()
                .anyOf(itemIds, (q, int id) => q.childIdEqualTo(id)),
          )
          .optional(
            !asParent,
            (q) => q
                .childIdEqualTo(itemId)
                .and()
                .anyOf(itemIds, (q, int id) => q.parentIdEqualTo(id)),
          )
          .findAll();

      // Cache compositions
      final compMap = {
        for (final comp in compModels)
          (asParent ? comp.childId : comp.parentId): comp,
      };

      final compositions = <CatalogComposition>[];

      for (final itemModel in itemModels) {
        final compModel = compMap[itemModel.id];

        if (compModel != null) {
          compositions.add(
            CatalogComposition(
              id: compModel.id,
              quantity: compModel.quantity,
              parent: asParent ? null : itemModel.toDomain(ignoreLinks: true),
              child: asParent ? itemModel.toDomain(ignoreLinks: true) : null,
            ),
          );
        }
      }

      return compositions;
    });
  }

  @override
  Future<void> addComposition({
    required int parentId,
    required int childId,
    int quantity = 1,
  }) async {
    // Safety
    if (parentId == childId) {
      throw ArgumentError('Item cannot be a composition of itself.');
    }
    if (quantity <= 0) {
      throw ArgumentError('Quantity must be greater than zero.');
    }

    await _isar.writeTxn(() async {
      // Safety
      final hasCycle = await _hasCircularDependency(parentId, childId);
      if (hasCycle) {
        throw StateError(
          'Cannot add composition: it would create a circular dependency.',
        );
      }

      final parent = await _isar.catalogItemModels.get(parentId);
      final child = await _isar.catalogItemModels.get(childId);

      if (parent == null || child == null) {
        throw Exception('Parent or Child item not found in DB.');
      }

      final existingComposition = await _isar.catalogCompositionModels
          .filter()
          .parentIdEqualTo(parentId)
          .and()
          .childIdEqualTo(childId)
          .findFirst();

      if (existingComposition != null) {
        existingComposition.quantity += quantity;
        await _isar.catalogCompositionModels.put(existingComposition);
      } else {
        final composition = CatalogCompositionModel()
          ..quantity = quantity
          ..parentId = parentId
          ..childId = childId;

        await _isar.catalogCompositionModels.put(composition);

        composition.parent.value = parent;
        composition.child.value = child;

        await composition.parent.save();
        await composition.child.save();
      }

      await _recalculateCounters(parentId);
      await _recalculateCounters(childId);
    });
  }

  @override
  Future<void> updateCompositionQuantity({
    required int compositionId,
    required int newQuantity,
  }) async {
    // Prevent invalid data at the database level.
    // If the quantity drops to zero, the business logic should call removeComposition instead.
    if (newQuantity <= 0) {
      throw ArgumentError(
        'Quantity must be greater than zero. Use removeComposition to delete the link.',
      );
    }

    await _isar.writeTxn(() async {
      // Fetch the existing relationship
      final composition = await _isar.catalogCompositionModels.get(
        compositionId,
      );

      if (composition == null) {
        throw Exception(
          'Composition with ID $compositionId not found in the database.',
        );
      }

      // Update the quantity and save it back
      composition.quantity = newQuantity;
      await _isar.catalogCompositionModels.put(composition);

      await _recalculateCounters(composition.parentId);
    });
  }

  @override
  Future<void> removeComposition(int compositionId) async {
    await _isar.writeTxn(() async {
      final composition = await _isar.catalogCompositionModels.get(
        compositionId,
      );
      if (composition == null) return;

      final cachedParentId = composition.parentId;
      final cachedChildId = composition.childId;

      await _isar.catalogCompositionModels.delete(compositionId);

      await _recalculateCounters(cachedParentId);
      await _recalculateCounters(cachedChildId);
    });
  }

  // =================================================
  // Helpers
  // =================================================

  /// Must be called inside transaction of other method of repository
  Future<void> _recalculateCounters(int itemId) async {
    final itemModel = await _isar.catalogItemModels.get(itemId);
    if (itemModel == null) return;

    // Count children
    final childrenCompositions = await _isar.catalogCompositionModels
        .filter()
        .parentIdEqualTo(itemId)
        .findAll();

    itemModel.uniqueChildrenCount = childrenCompositions.length;
    itemModel.totalChildrenCount = childrenCompositions.fold<int>(
      0,
      (sum, comp) => sum + comp.quantity,
    );

    // Count parents
    final parentCount = await _isar.catalogCompositionModels
        .filter()
        .childIdEqualTo(itemId)
        .count();

    itemModel.totalParentCount = parentCount;

    await _isar.catalogItemModels.put(itemModel);
  }

  /// Checks whether adding the relationship [targetChildId] to [targetParentId]
  /// will not result in a cyclic dependency. Uses the Breadth-First Search (BFS) algorithm.
  Future<bool> _hasCircularDependency(
    int targetParentId,
    int targetChildId,
  ) async {
    if (targetParentId == targetChildId) return true;

    // BFS queue
    final queue = Queue<int>()..add(targetChildId);
    final visited = <int>{};

    while (queue.isNotEmpty) {
      final currentId = queue.removeFirst();

      if (!visited.add(currentId)) continue;

      final childrenLinks = await _isar.catalogCompositionModels
          .filter()
          .parentIdEqualTo(currentId)
          .findAll();

      for (final link in childrenLinks) {
        if (link.childId == targetParentId) {
          return true;
        }

        if (!visited.contains(link.childId)) {
          queue.add(link.childId);
        }
      }
    }

    return false;
  }
}
