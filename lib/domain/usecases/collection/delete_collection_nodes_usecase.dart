import '../../repositories/collection_repository.dart';
import '../../repositories/inventory_repository.dart';
import '../../repositories/transaction_manager.dart';
import '../../services/collection_aggregation_service.dart';

/// Use Case for mass deletion of collection nodes.
///
/// Handles cross-domain data integrity: before a collection node is deleted,
/// any physical Inventory Items linked to it are detached (collectionId set to null),
/// ensuring physical items are not accidentally lost.
/// Triggers recalculation for surviving parent nodes.
class DeleteCollectionNodesUseCase {
  final CollectionRepository _collectionRepository;
  final InventoryRepository _inventoryRepository;
  final CollectionAggregationService _aggregationService;
  final TransactionManager _transactionManager;

  static const int _chunkSize = 500;

  const DeleteCollectionNodesUseCase(
    this._collectionRepository,
    this._inventoryRepository,
    this._aggregationService,
    this._transactionManager,
  );

  Future<void> call(List<int> ids) async {
    if (ids.isEmpty) return;

    await _transactionManager.execute(() async {
      final parentNodesToRecalculate = <int>{};
      final allNodesToDelete = <int>{...ids};

      // Gather surviving parents before deletion to update their math later
      for (final id in ids) {
        final node = await _collectionRepository.getNodeById(id);
        if (node != null &&
            node.parentId != null &&
            !ids.contains(node.parentId)) {
          parentNodesToRecalculate.add(node.parentId!);
        }

        // Properly load all descendants using chunking to avoid memory overload
        await _collectDescendants(id, allNodesToDelete);
      }

      // Cross-Domain Integrity: Detach inventory items for all nodes being deleted
      for (final nodeIdToDelete in allNodesToDelete) {
        await _detachInventoryChunk(nodeIdToDelete);
      }

      // Execute the mass deletion
      await _collectionRepository.deleteNodes(allNodesToDelete.toList());

      // Trigger recalculation for surviving parents
      for (final parentId in parentNodesToRecalculate) {
        await _aggregationService.recalculateForNode(parentId);
      }
    });
  }

  /// Safely fetches all descendants by sequentially iterating through repository pagination.
  Future<void> _collectDescendants(
    int rootId,
    Set<int> allNodesToDelete,
  ) async {
    int offset = 0;
    bool hasMore = true;

    while (hasMore) {
      final descendants = await _collectionRepository.getCollectionNodes(
        offset: offset,
        limit: _chunkSize,
        filter: CollectionFilter(currentRootId: rootId),
      );

      if (descendants.isEmpty) {
        hasMore = false;
      } else {
        allNodesToDelete.addAll(descendants.map((d) => d.id!));
        offset += _chunkSize;

        if (descendants.length < _chunkSize) {
          hasMore = false;
        }
      }
    }
  }

  /// Safely detaches inventory items by sequentially iterating through repository pagination.
  Future<void> _detachInventoryChunk(int collectionId) async {
    int offset = 0;
    bool hasMore = true;

    while (hasMore) {
      final inventoryItems = await _inventoryRepository.getInventoryItems(
        offset: offset,
        limit: _chunkSize,
        filter: InventoryFilter(collectionId: collectionId),
      );

      if (inventoryItems.isEmpty) {
        hasMore = false;
      } else {
        final detachedItems = inventoryItems
            .map(
              (item) =>
                  item.copyWith(collectionId: null, updatedAt: DateTime.now()),
            )
            .toList();

        await _inventoryRepository.updateItemsBulk(detachedItems);
        offset += _chunkSize;
      }
    }
  }
}
