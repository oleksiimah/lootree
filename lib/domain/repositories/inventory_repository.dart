import 'package:lootree/domain/entities/enums.dart';
import 'package:lootree/domain/entities/inventory_item.dart';

enum InventorySortDirection { ascending, descending }

enum InventorySortField {
  name,
  itemCode,
  createdAt,
  updatedAt,
  status,
  quantity,
  actualPurchasePrice,
  actualSellPrice,
}

class InventoryFilter {
  //Catalog attributes
  final String? searchQuery;
  final List<String>? tags;
  final bool? hasPhoto;
  final bool? isCatalogArchived;

  // Navigation filters (Foreign Keys)
  final bool? isRootNode;
  final int? catalogId;
  final int? collectionId;
  final int? parentId;

  // Item attributes
  final List<LifecycleStatus>? statuses;
  final bool? isComplete;

  // Prices
  final int? minActualPurchasePrice;
  final int? maxActualPurchasePrice;
  final int? minActualSellPrice;
  final int? maxActualSellPrice;

  final DateTime? minCreatedAt;
  final DateTime? maxCreatedAt;

  final DateTime? minUpdatedAt;
  final DateTime? maxUpdatedAt;

  const InventoryFilter({
    this.searchQuery,
    this.tags,
    this.hasPhoto,
    this.isCatalogArchived,
    this.isRootNode,
    this.catalogId,
    this.collectionId,
    this.parentId,
    this.statuses,
    this.isComplete,
    this.minActualPurchasePrice,
    this.maxActualPurchasePrice,
    this.minActualSellPrice,
    this.maxActualSellPrice,
    this.minCreatedAt,
    this.maxCreatedAt,
    this.minUpdatedAt,
    this.maxUpdatedAt,
  });
}

class InventorySort {
  final InventorySortField field;
  final InventorySortDirection direction;

  const InventorySort({
    this.field = InventorySortField.createdAt,
    this.direction = InventorySortDirection.descending,
  });
}

abstract class InventoryRepository {
  // ==========================================
  // CREATE
  // ==========================================

  /// Creates a new physical item in the inventory.
  ///
  /// Takes [item] (which must have id == null).
  /// If the item has a [parentId] != null, the implementation MUST increment
  /// the parent's `childrenCount` automatically.
  /// Returns the database-generated ID of the new item.
  Future<int> createItem(InventoryItem item);

  // =================================================
  // READ
  // =================================================

  /// Retrieves a paginated list of inventory items based on filters.
  ///
  /// To get items linked to a specific Catalog item: pass [InventoryFilter.catalogId].
  /// To get items inside a specific Collection: pass [InventoryFilter.collectionId].
  /// To get children of a specific Inventory item (e.g., items in a box): pass [InventoryFilter.parentId].
  Future<List<InventoryItem>> getInventoryItems({
    required int offset,
    required int limit,
    InventoryFilter? filter,
    InventorySort? sort,
  });

  /// Retrieves a single inventory item by its ID.
  ///
  /// Used for the detailed inventory item screen.
  /// The implementation should use `preloaded` mappers to eagerly fetch
  /// the linked `CatalogItem` to avoid N+1 queries on the UI.
  Future<InventoryItem?> getItemById(int id);

  // =================================================
  // UPDATE
  // =================================================

  /// Updates an existing inventory item.
  ///
  /// Takes an [item] (which id must NOT be null).
  /// Overwrites attributes (status, price, quantity, condition).
  /// DOES NOT update relationships (parentId). Use [assignToParent] for that.
  Future<void> updateItem(InventoryItem item);

  /// Bulk updates items in the local database.
  ///
  /// Used primarily for syncing denormalized data (like catalog names/prices)
  /// after a mass update from the API or Catalog, or mass status changes.
  Future<void> updateItemsBulk(List<InventoryItem> items);

  // =================================================
  // DELETE
  // =================================================

  /// Mass deletion of inventory items.
  ///
  /// Implementation MUST handle relationships:
  /// 1. If a deleted item has children, those children should either be deleted (cascade)
  ///    or unlinked (parentId set to null). Business logic decides.
  /// 2. If a deleted item is a child, the parent's `childrenCount` MUST be recalculated.
  Future<void> deleteItems(List<int> ids);

  // =================================================
  // RELATIONSHIPS
  // =================================================

  /// Assigns an existing inventory item (child) to another existing inventory item (parent).
  ///
  /// Example: Putting a physical sword (childId) into a physical box (parentId).
  /// Implementation MUST recalculate the `childrenCount` of the parent.
  /// Throws an error if [childId] == [parentId] or if it creates a circular dependency.
  Future<void> assignToParent({required int childId, required int parentId});

  /// Removes a child item from its current parent.
  ///
  /// Example: Taking a sword out of a box. The sword still exists in inventory,
  /// but it's no longer inside that specific box.
  /// Implementation MUST decrement the `childrenCount` of the old parent.
  Future<void> removeFromParent(int childId);
}
