import '../../entities/inventory_item.dart';
import '../../repositories/collection_repository.dart';
import '../../repositories/inventory_repository.dart';
import '../../repositories/transaction_manager.dart';
import '../../services/collection_aggregation_service.dart';

/// Use Case for deleting inventory items.
/// Recursively finds and deletes all child items (physical cascade delete)
/// and maintains the cached progress of any linked collection nodes.
class DeleteInventoryItemsUseCase {
  final InventoryRepository _inventoryRepository;
  final CollectionRepository _collectionRepository;
  final CollectionAggregationService _aggregationService;
  final TransactionManager _transactionManager;

  static const int _chunkSize = 500;

  const DeleteInventoryItemsUseCase(
    this._inventoryRepository,
    this._collectionRepository,
    this._aggregationService,
    this._transactionManager,
  );

  Future<void> call(List<int> ids) async {
    if (ids.isEmpty) return;

    await _transactionManager.execute(() async {
      final itemsToDelete = <InventoryItem>[];

      // Recursively gather all items starting from provided IDs
      for (final id in ids) {
        final item = await _inventoryRepository.getItemById(id);
        if (item != null && !itemsToDelete.any((i) => i.id == id)) {
          itemsToDelete.add(item);
          await _collectChildren(id, itemsToDelete);
        }
      }

      if (itemsToDelete.isEmpty) return;

      // Group quantities to deduct by collection ID
      final collectionDeductions = <int, int>{};
      final idsToDelete = <int>[];

      for (final item in itemsToDelete) {
        idsToDelete.add(item.id!);
        if (item.collectionId != null) {
          collectionDeductions[item.collectionId!] =
              (collectionDeductions[item.collectionId!] ?? 0) + item.quantity;
        }
      }

      // 1. Delete physical inventory
      await _inventoryRepository.deleteItems(idsToDelete);

      // 2. Synchronize Collection Tree Progress
      final parentNodesToRecalculate = <int>{};

      for (final entry in collectionDeductions.entries) {
        final collectionId = entry.key;
        final qtyToRemove = entry.value;

        final node = await _collectionRepository.getNodeById(collectionId);
        if (node != null) {
          final newProgress = (node.cachedProgress - qtyToRemove).clamp(
            0,
            999999,
          );
          final updatedNode = node.updateProgress(newProgress);
          await _collectionRepository.updateNode(updatedNode);

          if (updatedNode.parentId != null) {
            parentNodesToRecalculate.add(updatedNode.parentId!);
          }
        }
      }

      for (final parentId in parentNodesToRecalculate) {
        await _aggregationService.recalculateForNode(parentId);
      }
    });
  }

  Future<void> _collectChildren(
    int parentId,
    List<InventoryItem> itemsToUpdate,
  ) async {
    int offset = 0;
    bool hasMore = true;

    while (hasMore) {
      final children = await _inventoryRepository.getInventoryItems(
        offset: offset,
        limit: _chunkSize,
        filter: InventoryFilter(parentId: parentId),
      );

      if (children.isEmpty) break;

      for (final child in children) {
        if (child.id != null && !itemsToUpdate.any((i) => i.id == child.id)) {
          itemsToUpdate.add(child);
          await _collectChildren(child.id!, itemsToUpdate);
        }
      }

      if (children.length < _chunkSize) {
        hasMore = false;
      } else {
        offset += _chunkSize;
      }
    }
  }
}
