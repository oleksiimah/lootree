import 'package:lootree/domain/entities/enums.dart';
import 'package:lootree/domain/entities/collection_node.dart';

enum CollectionSortDirection { ascending, descending }

enum CollectionSortField {
  name,
  createdAt,
  updatedAt,
  progress,
  targetQty,
  cachedNewPrice,
  cachedUsedPrice,
}

class CollectionFilter {
  final String? searchQuery;

  // Domain specific
  final List<LogicalType>? logicalTypes;

  // Progress
  final int? minProgress;
  final int? maxProgress;

  // Prices
  final int? minCachedNewPrice;
  final int? maxCachedNewPrice;
  final int? minCachedUsedPrice;
  final int? maxCachedUsedPrice;

  // Dates
  final DateTime? minCreatedAt;
  final DateTime? maxCreatedAt;
  final DateTime? minUpdatedAt;
  final DateTime? maxUpdatedAt;

  // Navigation & Cross-domain (Implicit filters, NOT shown in bottom sheet)
  final int? currentRootId;
  final int? minRelativeDepth;
  final int? maxRelativeDepth;
  final int? catalogId;

  const CollectionFilter({
    this.searchQuery,
    this.logicalTypes,
    this.minProgress,
    this.maxProgress,
    this.minCachedNewPrice,
    this.maxCachedNewPrice,
    this.minCachedUsedPrice,
    this.maxCachedUsedPrice,
    this.minCreatedAt,
    this.maxCreatedAt,
    this.minUpdatedAt,
    this.maxUpdatedAt,
    this.currentRootId,
    this.minRelativeDepth,
    this.maxRelativeDepth,
    this.catalogId,
  });
}

class CollectionSort {
  final CollectionSortField field;
  final CollectionSortDirection direction;

  const CollectionSort({
    this.field = CollectionSortField.createdAt,
    this.direction = CollectionSortDirection.descending,
  });
}

abstract class CollectionRepository {
  // ==========================================
  // CREATE
  // ==========================================

  /// Creates a new node in the collection tree.
  ///
  /// Takes a [node] (which must have id == null).
  /// If [node.parentId] is provided, it is created as a child.
  /// The implementation MUST generate the absolute `depthLevel` and `fullPath`
  /// automatically based on its parent.
  /// Returns the database-generated ID of the new node.
  Future<int> createNode(CollectionNode node);

  // =================================================
  // READ
  // =================================================

  /// Retrieves a paginated list of collection nodes based on filters.
  ///
  /// This method powers the main collection view. The implementation MUST
  /// handle the translation of relative depth ([CollectionFilter.minRelativeDepth],
  /// [CollectionFilter.maxRelativeDepth]) into absolute database queries using
  /// the `depthLevel` and `fullPath` fields.
  Future<List<CollectionNode>> getCollectionNodes({
    required int offset,
    required int limit,
    CollectionFilter? filter,
    CollectionSort? sort,
  });

  /// Retrieves a single collection node by its ID.
  ///
  /// The implementation should use `preloaded` mappers to eagerly fetch
  /// the linked `CatalogItem` to avoid N+1 queries on the UI.
  Future<CollectionNode?> getNodeById(int id);

  // =================================================
  // UPDATE
  // =================================================

  /// Updates an existing collection node.
  ///
  /// Takes a [node] (which id must NOT be null).
  /// Overwrites primitive attributes (name, logicalType, targetQty).
  /// DOES NOT update tree relationships (parentId). Use [moveNode] for that.
  Future<void> updateNode(CollectionNode node);

  //// Bulk updates items in the local database.
  ///
  /// Used primarily for syncing denormalized data (like prices/photos)
  /// after a mass update from the API or Catalog.
  /// The implementation MUST ensure that all internal links are preserved.
  Future<void> updateNodesBulk(List<CollectionNode> nodes);

  // =================================================
  // DELETE
  // =================================================

  /// Mass deletion of collection nodes.
  ///
  /// Implementation MUST handle relationships:
  /// Deleting a node acts as a cascading delete for all its children.
  /// The implementation should use `fullPath` to quickly find and delete
  /// the entire branch.
  Future<void> deleteNodes(List<int> ids);

  // =================================================
  // RELATIONSHIPS (TREE MOVEMENT)
  // =================================================

  /// Moves a node to a new location in the tree.
  ///
  /// [nodeId] - The ID of the node to move.
  /// [newParentId] - The ID of the new parent. If null, the node becomes a root node.
  ///
  /// Implementation MUST:
  /// 1. Recalculate `depthLevel` and `fullPath` for the moved node.
  /// 2. CASCADING: Recalculate `depthLevel` and `fullPath` for ALL descendants
  ///    of the moved node.
  ///
  /// WARNING: Circular dependency validation MUST be done prior to calling this method.
  Future<void> moveNode({required int nodeId, required int? newParentId});
}
