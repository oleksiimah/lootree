import 'package:isar_community/isar.dart';
import 'package:lootree/data/models/catalog_composition_model.dart';
import 'package:lootree/domain/entities/catalog_composition.dart';
import 'package:lootree/domain/entities/enums.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../../domain/entities/catalog_item.dart';
import '../models/catalog_item_model.dart';
import '../mappers/catalog_mapper.dart';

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
          (q) =>
              q.partOf((q) => q.parent((p) => p.idEqualTo(filter!.parentId!))),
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
  }

  @override
  Future<CatalogItem?> getItemById(int id) async {
    final model = await _isar.catalogItemModels.get(id);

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

    final itemModel = item.toIsar();

    itemModel.updatedAt = DateTime.now();

    await _isar.writeTxn(() async {
      await _isar.catalogItemModels.put(itemModel);
    });
  }

  @override
  Future<void> updateItemsBulk(List<CatalogItem> items) async {
    if (items.isEmpty) return;

    final models = items.map((item) {
      final model = item.toIsar();
      model.updatedAt = DateTime.now();
      return model;
    }).toList();

    await _isar.writeTxn(() async {
      await _isar.catalogItemModels.putAll(models);
    });
  }

  // =================================================
  // DELETE
  // =================================================

  @override
  Future<void> deleteItems(List<int> ids) async {
    if (ids.isEmpty) return;

    await _isar.writeTxn(() async {
      // Delete all compositions
      final compositionsToDelete = await _isar.catalogCompositionModels
          .filter()
          .parent((p) => p.anyOf(ids, (q, id) => q.idEqualTo(id)))
          .or()
          .child((c) => c.anyOf(ids, (q, id) => q.idEqualTo(id)))
          .idProperty()
          .findAll();

      if (compositionsToDelete.isNotEmpty) {
        await _isar.catalogCompositionModels.deleteAll(compositionsToDelete);
      }

      // Delete items themselfs
      await _isar.catalogItemModels.deleteAll(ids);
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

    // Reconstruct the CatalogComposition domain objects to include quantities
    final compositions = <CatalogComposition>[];

    for (final itemModel in itemModels) {
      CatalogCompositionModel? compModel;

      if (asParent) {
        // Fetch the specific composition relationship to get the quantity
        compModel = await _isar.catalogCompositionModels
            .filter()
            .parent((p) => p.idEqualTo(itemId))
            .and()
            .child((c) => c.idEqualTo(itemModel.id))
            .findFirst();

        if (compModel != null) {
          compositions.add(
            CatalogComposition(
              id: compModel.id,
              quantity: compModel.quantity,
              parent: null,
              child: itemModel.toDomain(
                ignoreLinks: true,
              ), // Include the child item
            ),
          );
        }
      } else {
        // Fetch the specific composition relationship to get the quantity
        compModel = await _isar.catalogCompositionModels
            .filter()
            .child((c) => c.idEqualTo(itemId))
            .and()
            .parent((p) => p.idEqualTo(itemModel.id))
            .findFirst();

        if (compModel != null) {
          compositions.add(
            CatalogComposition(
              id: compModel.id,
              quantity: compModel.quantity,
              parent: itemModel.toDomain(
                ignoreLinks: true,
              ), // Include the parent item
              child: null,
            ),
          );
        }
      }
    }

    return compositions;
  }

  @override
  Future<void> addComposition({
    required int parentId,
    required int childId,
    int quantity = 1,
  }) async {
    await _isar.writeTxn(() async {
      // 1. Знаходимо обидва об'єкти (вони вже мають існувати)
      final parent = await _isar.catalogItemModels.get(parentId);
      final child = await _isar.catalogItemModels.get(childId);

      if (parent == null || child == null) {
        throw Exception('Parent or Child item not found in DB.');
      }

      final composition = CatalogCompositionModel()..quantity = quantity;
      await _isar.catalogCompositionModels.put(composition);

      composition.parent.value = parent;
      composition.child.value = child;

      await composition.parent.save();
      await composition.child.save();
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
    });
  }

  @override
  Future<void> removeComposition(int compositionId) async {
    await _isar.writeTxn(() async {
      // Destroy the link (the composition record) between parent and a child
      await _isar.catalogCompositionModels.delete(compositionId);
    });
  }
}
