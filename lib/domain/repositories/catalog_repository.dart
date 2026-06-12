import 'package:lootree/domain/entities/catalog_composition.dart';

import '../entities/catalog_item.dart';
import '../entities/enums.dart';

enum SortDirection { ascending, descending }

enum CatalogSortField {
  name,
  itemCode,
  createdAt,
  updatedAt,
  newPrice,
  usedPrice,
  defaultPurchasePrice,
  defaultSellPrice,
  totalInventoryCount,
  uniqueCollectionCount,
  totalCollectionCount,
  uniqueChildrenCount,
  totalChildrenCount,
  totalParentCount,
}

class CatalogFilter {
  final String? searchQuery;
  final List<String>? tags;
  final List<SourceType>? sourceTypes;

  final bool? hasPhoto;

  final int? minNewPrice;
  final int? maxNewPrice;

  final int? minUsedPrice;
  final int? maxUsedPrice;

  final int? minDefaultPurchasePrice;
  final int? maxDefaultPurchasePrice;

  final int? minDefaultSellPrice;
  final int? maxDefaultSellPrice;

  final bool? isArchived;

  final DateTime? minCreatedAt;
  final DateTime? maxCreatedAt;

  final DateTime? minUpdatedAt;
  final DateTime? maxUpdatedAt;

  const CatalogFilter({
    this.searchQuery,
    this.tags,
    this.sourceTypes,
    this.hasPhoto,
    this.minNewPrice,
    this.maxNewPrice,
    this.minUsedPrice,
    this.maxUsedPrice,
    this.minDefaultPurchasePrice,
    this.maxDefaultPurchasePrice,
    this.minDefaultSellPrice,
    this.maxDefaultSellPrice,
    this.isArchived,
    this.minCreatedAt,
    this.maxCreatedAt,
    this.minUpdatedAt,
    this.maxUpdatedAt,
  });
}

class CatalogSort {
  final CatalogSortField field;
  final SortDirection direction;

  const CatalogSort({
    this.field = CatalogSortField.createdAt,
    this.direction = SortDirection.descending,
  });
}

abstract class CatalogRepository {
  // ==========================================
  // CREATE
  // ==========================================

  /// Creates a new item in the catalog.
  ///
  /// Takes [item] (which must have id null).
  /// Returns the database-generated ID of the new item.
  ///
  /// NOTE: This method saves ONLY primitive fields. Relationships
  /// (consistsOf, partOf) should be managed via Composition methods.
  Future<int> createItem(CatalogItem item);

  /// Creates multiple items in the catalog using a single bulk transaction.
  /// Returns a list of database-generated IDs corresponding to the input list order.
  Future<List<int>> createItemsBulk(List<CatalogItem> items);

  // =================================================
  // READ
  // =================================================

  /// Gets a page of catalog objects, taking into account filters.
  ///
  /// [offset] - the number of elements to skip (beginning of the page).
  /// [limit] - the maximum number of elements to load (page size).
  /// [filter] - an optional object with filtering settings.
  Future<List<CatalogItem>> getCatalogItems({
    required int offset,
    required int limit,
    CatalogFilter? filter,
    CatalogSort? sort,
  });

  /// Gets a single object by its ID.
  ///
  /// Used for the details screen. Returns ONLY primitive fields of the item.
  /// Relationships should be loaded lazily via [getCompositions].
  Future<CatalogItem?> getItemById(int id);

  /// Gets a single object by its external API query string.
  /// Used by synchronization Use Cases to check for existing duplicates.
  Future<CatalogItem?> getItemByApiQuery(String apiQuery);

  // =================================================
  // UPDATE (Items)
  // =================================================

  /// Updates an existing catalog object.
  ///
  /// Takes an [item] (which id must NOT be null).
  /// Overwrites ONLY primitive fields (name, price, tags, etc.).
  /// DOES NOT update relationships (consistsOf, partOf).
  Future<void> updateItem(CatalogItem item);

  /// Bulk updates items in the local database (e.g., after fetching from API).
  Future<void> updateItemsBulk(List<CatalogItem> items);

  // =================================================
  // DELETE
  // =================================================

  /// Mass deletion of objects.
  ///
  /// Implementation should ensure that linked CatalogCompositionModel
  /// entries are also cleaned up (cascading delete).
  /// Additionally, it MUST trigger recalculation of counter fields
  /// for all items that were parents or children of the deleted items.
  Future<void> deleteItems(List<int> ids);

  // =================================================
  // Compositions / Relationships)
  // =================================================

  /// Retrieves a paginated list of compositions (relationships) for a specific catalog item.
  ///
  /// This method is primarily used to display the contents of a bundle (its children)
  /// or to find which bundles contain a specific item (its parents).
  /// It fully supports filtering and sorting applied directly to the linked items.
  ///
  /// [itemId] - The ID of the item for which relationships are being queried.
  /// [asParent] - If true, retrieves the children of [itemId]. If false, retrieves the parents of [itemId].
  /// [offset] - The number of items to skip (for pagination).
  /// [limit] - The maximum number of items to return.
  /// [filter] - Optional filtering criteria applied to the linked items.
  /// [sort] - Optional sorting criteria applied to the linked items.
  Future<List<CatalogComposition>> getCompositions({
    required int itemId,
    required bool asParent,
    required int offset,
    required int limit,
    CatalogFilter? filter,
    CatalogSort? sort,
  });

  /// Links two existing items together, making [childId] a part of [parentId].
  Future<void> addComposition({
    required int parentId,
    required int childId,
    int quantity = 1,
  });

  /// Updates the quantity of a specific composition.
  ///
  /// Requires the ID of the CatalogCompositionModel itself.
  Future<void> updateCompositionQuantity({
    required int compositionId,
    required int newQuantity,
  });

  /// Removes a specific composition link.
  ///
  /// Does not delete the items themselves, only the link between them.
  Future<void> removeComposition(int compositionId);
}
