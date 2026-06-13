import 'package:isar_community/isar.dart';
import 'package:lootree/data/mappers/local/catalog_mapper.dart';
import 'package:lootree/data/mappers/local/collection_mapper.dart';
import 'package:lootree/data/models/local/catalog_item_model.dart';
import 'package:lootree/data/models/local/collection_node_model.dart';
import 'package:lootree/domain/entities/collection_node.dart';
import 'package:lootree/domain/entities/enums.dart';
import 'package:lootree/domain/repositories/collection_repository.dart';

class IsarCollectionRepository implements CollectionRepository {
  final Isar _isar;

  const IsarCollectionRepository(this._isar);

  // ==========================================
  // CREATE
  // ==========================================

  @override
  Future<int> createNode(CollectionNode node) async {
    if (node.id != null) {
      throw ArgumentError('Cannot create a node: id must be null.');
    }

    final nodeModel = node.toIsar();

    // Bind the reference product from the Catalog (if it is a Leaf node)
    CatalogItemModel? catalogItem;
    if (nodeModel.catalogId != null) {
      catalogItem = await _isar.catalogItemModels.get(nodeModel.catalogId!);
      if (catalogItem != null) {
        nodeModel.catalogRef.value = catalogItem;
      }
    }

    // First save: we get the auto-generated ID from Isar
    final newId = await _isar.collectionNodeModels.put(nodeModel);

    // Calculate the tree structure (Materialized Path and Depth)
    if (nodeModel.parentId == null) {
      // Root node
      nodeModel.depthLevel = 1;
      nodeModel.fullPath = '/$newId/';
    } else {
      // Child node
      final parent = await _isar.collectionNodeModels.get(nodeModel.parentId!);
      if (parent == null) {
        throw StateError(
          'Cannot assign to parent: Parent node with ID ${nodeModel.parentId} does not exist.',
        );
      }

      nodeModel.depthLevel = parent.depthLevel + 1;
      nodeModel.fullPath = '${parent.fullPath}$newId/';

      // Update the IsarLinks for the parent
      parent.consistsOf.add(nodeModel);
      await parent.consistsOf.save();
    }

    // Second save: write the calculated fullPath and depthLevel
    await _isar.collectionNodeModels.put(nodeModel);

    // Save the link to the directory
    if (catalogItem != null) {
      await nodeModel.catalogRef.save();
    }

    return newId;
  }

  // =================================================
  // READ
  // =================================================

  @override
  Future<List<CollectionNode>> getCollectionNodes({
    required int offset,
    required int limit,
    CollectionFilter? filter,
    CollectionSort? sort,
  }) async {
    int baseDepth = 0;
    String? basePath;

    // Determine the absolute reference point (if we are inside a folder)
    if (filter?.currentRootId != null) {
      final rootNode = await _isar.collectionNodeModels.get(
        filter!.currentRootId!,
      );
      if (rootNode != null) {
        baseDepth = rootNode.depthLevel;
        basePath = rootNode.fullPath;
      } else {
        return []; // If the parent node is not found, return an empty list
      }
    }

    // Recursive search if search query is not empty and no given depth
    final isSearching =
        filter?.searchQuery != null && filter!.searchQuery!.isNotEmpty;
    final isUnbounded = isSearching && filter.maxRelativeDepth == null;

    final minAbsDepth = baseDepth + (filter?.minRelativeDepth ?? 1);
    final maxAbsDepth = isUnbounded
        ? null
        : baseDepth + (filter?.maxRelativeDepth ?? 1);

    // Build query
    final filteredQuery = _isar.collectionNodeModels
        .filter()
        // Hierarchy
        .optional(
          basePath != null,
          (q) => q
              .fullPathStartsWith(basePath!)
              .and()
              .not()
              .idEqualTo(
                filter!.currentRootId!,
              ), // Cut off the folder we are in
        )
        .optional(
          !isUnbounded,
          (q) => q.depthLevelBetween(minAbsDepth, maxAbsDepth!),
        )
        .optional(isUnbounded, (q) => q.depthLevelGreaterThan(minAbsDepth - 1))
        // Search
        .optional(
          isSearching,
          (q) => q.group(
            (q) => q
                .nameContains(filter!.searchQuery!, caseSensitive: false)
                .or()
                .cachedItemCodeContains(
                  filter.searchQuery!,
                  caseSensitive: false,
                ),
          ),
        )
        // Logical Types
        .optional(
          filter?.logicalTypes != null && filter!.logicalTypes!.isNotEmpty,
          (q) => q.anyOf(
            filter!.logicalTypes!,
            (q, LogicalType type) => q.logicalTypeEqualTo(type),
          ),
        )
        // Catalog reference
        .optional(
          filter?.catalogId != null,
          (q) => q.catalogIdEqualTo(filter!.catalogId!),
        )
        // Progress
        .optional(
          filter?.minProgress != null,
          (q) => q.cachedProgressGreaterThan(filter!.minProgress! - 1),
        )
        .optional(
          filter?.maxProgress != null,
          (q) => q.cachedProgressLessThan(filter!.maxProgress! + 1),
        )
        // Cached New Price
        .optional(
          filter?.minCachedNewPrice != null,
          (q) => q.cachedNewPriceGreaterThan(filter!.minCachedNewPrice! - 1),
        )
        .optional(
          filter?.maxCachedNewPrice != null,
          (q) => q.cachedNewPriceLessThan(filter!.maxCachedNewPrice! + 1),
        )
        // Cached Used Price
        .optional(
          filter?.minCachedUsedPrice != null,
          (q) => q.cachedUsedPriceGreaterThan(filter!.minCachedUsedPrice! - 1),
        )
        .optional(
          filter?.maxCachedUsedPrice != null,
          (q) => q.cachedUsedPriceLessThan(filter!.maxCachedUsedPrice! + 1),
        )
        // Created At
        .optional(
          filter?.minCreatedAt != null,
          (q) => q.createdAtGreaterThan(
            filter!.minCreatedAt!.subtract(const Duration(milliseconds: 1)),
          ),
        )
        .optional(
          filter?.maxCreatedAt != null,
          (q) => q.createdAtLessThan(
            filter!.maxCreatedAt!.add(const Duration(days: 1)),
          ),
        )
        // Updated At
        .optional(
          filter?.minUpdatedAt != null,
          (q) => q.updatedAtGreaterThan(
            filter!.minUpdatedAt!.subtract(const Duration(milliseconds: 1)),
          ),
        )
        .optional(
          filter?.maxUpdatedAt != null,
          (q) => q.updatedAtLessThan(
            filter!.maxUpdatedAt!.add(const Duration(days: 1)),
          ),
        );

    // Sort
    final sortField = sort?.field ?? CollectionSortField.createdAt;
    final isAsc = sort?.direction == CollectionSortDirection.ascending;

    List<CollectionNodeModel> models;

    switch (sortField) {
      case CollectionSortField.name:
        models =
            await (isAsc
                    ? filteredQuery.sortByName()
                    : filteredQuery.sortByNameDesc())
                .offset(offset)
                .limit(limit)
                .findAll();
        break;
      case CollectionSortField.progress:
        models =
            await (isAsc
                    ? filteredQuery.sortByCachedProgress()
                    : filteredQuery.sortByCachedProgressDesc())
                .offset(offset)
                .limit(limit)
                .findAll();
        break;
      case CollectionSortField.targetQty:
        models =
            await (isAsc
                    ? filteredQuery.sortByTargetCollectionQty()
                    : filteredQuery.sortByTargetCollectionQtyDesc())
                .offset(offset)
                .limit(limit)
                .findAll();
        break;
      case CollectionSortField.cachedNewPrice:
        models =
            await (isAsc
                    ? filteredQuery.sortByCachedNewPrice()
                    : filteredQuery.sortByCachedNewPriceDesc())
                .offset(offset)
                .limit(limit)
                .findAll();
        break;
      case CollectionSortField.cachedUsedPrice:
        models =
            await (isAsc
                    ? filteredQuery.sortByCachedUsedPrice()
                    : filteredQuery.sortByCachedUsedPriceDesc())
                .offset(offset)
                .limit(limit)
                .findAll();
        break;
      case CollectionSortField.createdAt:
        models =
            await (isAsc
                    ? filteredQuery.sortByCreatedAt()
                    : filteredQuery.sortByCreatedAtDesc())
                .offset(offset)
                .limit(limit)
                .findAll();
        break;
      case CollectionSortField.updatedAt:
        models =
            await (isAsc
                    ? filteredQuery.sortByUpdatedAt()
                    : filteredQuery.sortByUpdatedAtDesc())
                .offset(offset)
                .limit(limit)
                .findAll();
        break;
    }

    if (models.isEmpty) return [];

    // Preload of catalog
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

    return models.map((m) {
      return m.toDomain(
        ignoreLinks: true,
        preloadedCatalog: catalogMap[m.catalogId],
      );
    }).toList();
  }

  @override
  Future<CollectionNode?> getNodeById(int id) async {
    final model = await _isar.collectionNodeModels.get(id);
    if (model == null) return null;

    // Explicit catalog item loading
    await model.catalogRef.load();

    final preloadedCatalog = model.catalogRef.value?.toDomain(
      ignoreLinks: true,
    );

    return model.toDomain(
      ignoreLinks: true,
      preloadedCatalog: preloadedCatalog,
    );
  }

  // =================================================
  // UPDATE
  // =================================================

  @override
  Future<void> updateNode(CollectionNode node) async {
    if (node.id == null) {
      throw ArgumentError('Cannot update a node: id must not be null.');
    }

    final existingModel = await _isar.collectionNodeModels.get(node.id!);
    if (existingModel == null) {
      throw Exception(
        'Collection node with id ${node.id} not found in database.',
      );
    }

    // Update attributes
    existingModel.name = node.name;
    existingModel.logicalType = node.logicalType;
    existingModel.targetCollectionQty = node.targetCollectionQty;
    existingModel.updatedAt = DateTime.now();

    // If catalog reference changes, update cached
    if (existingModel.catalogId != node.catalogId) {
      existingModel.catalogId = node.catalogId;

      if (node.catalogId != null) {
        final catalogItem = await _isar.catalogItemModels.get(node.catalogId!);
        if (catalogItem != null) {
          existingModel.catalogRef.value = catalogItem;
          existingModel.cachedItemCode = catalogItem.itemCode;
        }
      } else {
        existingModel.catalogRef.value = null;
        existingModel.cachedItemCode = null;
      }

      await existingModel.catalogRef.save();
    }

    await _isar.collectionNodeModels.put(existingModel);
  }

  @override
  Future<void> updateNodesBulk(List<CollectionNode> nodes) async {
    if (nodes.isEmpty) return;

    // Collect all ids for bulk operation
    final ids = nodes.map((node) {
      if (node.id == null) {
        throw ArgumentError('Cannot update a node: id must not be null.');
      }
      return node.id!;
    }).toList();

    // One query for all models
    final existingModels = await _isar.collectionNodeModels.getAll(ids);
    final modelsToUpdate = <CollectionNodeModel>[];

    for (int i = 0; i < nodes.length; i++) {
      final node = nodes[i];
      final existingModel = existingModels[i];

      if (existingModel == null) {
        throw Exception(
          'Collection node with id ${node.id} not found in database.',
        );
      }

      // Update attributes
      existingModel.name = node.name;
      existingModel.targetCollectionQty = node.targetCollectionQty;
      existingModel.cachedProgress = node.cachedProgress;

      existingModel.cachedNewPrice = node.cachedNewPrice;
      existingModel.cachedUsedPrice = node.cachedUsedPrice;
      existingModel.cachedPhotoUrl = node.cachedPhotoUrl;
      existingModel.cachedItemCode = node.cachedItemCode;

      existingModel.logicalType = node.logicalType;
      existingModel.updatedAt = DateTime.now();

      // Catalog reference
      if (existingModel.catalogId != node.catalogId) {
        existingModel.catalogId = node.catalogId;

        if (node.catalogId != null) {
          final catalogItem = await _isar.catalogItemModels.get(
            node.catalogId!,
          );
          existingModel.catalogRef.value = catalogItem;
        } else {
          existingModel.catalogRef.value = null;
        }
        await existingModel.catalogRef.save();
      }
      modelsToUpdate.add(existingModel);
    }

    await _isar.collectionNodeModels.putAll(modelsToUpdate);
  }

  // =================================================
  // DELETE
  // =================================================

  @override
  Future<void> deleteNodes(List<int> ids) async {
    if (ids.isEmpty) return;

    final targetNodes = (await _isar.collectionNodeModels.getAll(
      ids,
    )).whereType<CollectionNodeModel>().toList();

    if (targetNodes.isEmpty) return;

    // Sort models by depth
    targetNodes.sort((a, b) => a.depthLevel.compareTo(b.depthLevel));

    final allIdsToDelete = <int>{};

    // Find ancestors
    for (final node in targetNodes) {
      // if already have node as ancestor of previous, then skip
      if (allIdsToDelete.contains(node.id)) {
        continue;
      }

      // Find branch
      final descendants = await _isar.collectionNodeModels
          .filter()
          .fullPathStartsWith(node.fullPath)
          .findAll();

      // Add folder and its ancestors
      allIdsToDelete.addAll(descendants.map((d) => d.id));
    }

    final idsList = allIdsToDelete.toList();

    await _isar.collectionNodeModels.deleteAll(idsList);
  }

  // =================================================
  // RELATIONSHIPS
  // =================================================

  @override
  Future<void> moveNode({
    required int nodeId,
    required int? newParentId,
  }) async {
    // Basic argument safety
    if (nodeId == newParentId) {
      throw ArgumentError('Cannot move a node into itself.');
    }

    final node = await _isar.collectionNodeModels.get(nodeId);
    if (node == null) {
      throw Exception('Node with ID $nodeId not found.');
    }

    // If already in this folder, do nothing
    if (node.parentId == newParentId) return;

    final oldFullPath = node.fullPath;
    final oldDepthLevel = node.depthLevel;
    final oldParentId = node.parentId;

    CollectionNodeModel? newParent;
    if (newParentId != null) {
      newParent = await _isar.collectionNodeModels.get(newParentId);
      if (newParent == null) {
        throw Exception('New parent node with ID $newParentId not found.');
      }
    }

    // Unlink from old parent
    if (oldParentId != null) {
      final oldParent = await _isar.collectionNodeModels.get(oldParentId);
      if (oldParent != null) {
        oldParent.consistsOf.remove(node);
        await oldParent.consistsOf.save();
      }
    }

    // Update node
    node.parentId = newParentId;
    if (newParent == null) {
      node.depthLevel = 1;
      node.fullPath = '/$nodeId/';
    } else {
      node.depthLevel = newParent.depthLevel + 1;
      node.fullPath = '${newParent.fullPath}$nodeId/';

      // Link to new parent
      newParent.consistsOf.add(node);
      await newParent.consistsOf.save();
    }
    node.updatedAt = DateTime.now();

    await _isar.collectionNodeModels.put(node);

    // Cascade update of all descendants
    final newFullPath = node.fullPath;
    final depthDifference = node.depthLevel - oldDepthLevel;

    // Find all descendants (excluding this node itself as it's already updated)
    final descendants = await _isar.collectionNodeModels
        .filter()
        .fullPathStartsWith(oldFullPath)
        .and()
        .not()
        .idEqualTo(nodeId)
        .findAll();

    if (descendants.isNotEmpty) {
      for (final descendant in descendants) {
        // Change old part of path to new
        descendant.fullPath = descendant.fullPath.replaceFirst(
          oldFullPath,
          newFullPath,
        );
        // Change depth on difference
        descendant.depthLevel += depthDifference;
        descendant.updatedAt = DateTime.now();
      }
      await _isar.collectionNodeModels.putAll(descendants);
    }
  }
}
