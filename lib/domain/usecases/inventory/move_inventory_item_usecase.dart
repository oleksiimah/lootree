import '../../repositories/collection_repository.dart';
import '../../repositories/inventory_repository.dart';
import '../../repositories/transaction_manager.dart';
import '../../services/collection_aggregation_service.dart';

/// Use Case for moving an inventory item to a new parent or collection.
/// Automatically handles collection progress updates for both old and new containers.
class MoveInventoryItemUseCase {
  final InventoryRepository _inventoryRepository;
  final CollectionRepository _collectionRepository;
  final CollectionAggregationService _aggregationService;
  final TransactionManager _transactionManager;

  const MoveInventoryItemUseCase(
    this._inventoryRepository,
    this._collectionRepository,
    this._aggregationService,
    this._transactionManager,
  );

  Future<void> call({
    required int itemId,
    int? newParentId,
    int? newCollectionId,
  }) async {
    await _transactionManager.execute(() async {
      final item = await _inventoryRepository.getItemById(itemId);
      if (item == null) throw Exception('Item not found.');

      final oldCollectionId = item.collectionId;
      final quantity = item.quantity;

      final updatedItem = item.copyWith(
        parentId: newParentId,
        collectionId: newCollectionId,
        updatedAt: DateTime.now(),
      );

      await _inventoryRepository.updateItem(updatedItem);

      // Handle Cross-Domain Sync if the collection assignment changed
      if (oldCollectionId != newCollectionId) {
        // 1. Decrease progress in the old collection
        if (oldCollectionId != null) {
          final oldNode = await _collectionRepository.getNodeById(
            oldCollectionId,
          );
          if (oldNode != null) {
            final newProgress = (oldNode.cachedProgress - quantity).clamp(
              0,
              999999,
            );
            final updatedOldNode = oldNode.updateProgress(newProgress);
            await _collectionRepository.updateNode(updatedOldNode);

            if (updatedOldNode.parentId != null) {
              await _aggregationService.recalculateForNode(
                updatedOldNode.parentId!,
              );
            }
          }
        }

        // 2. Increase progress in the new collection
        if (newCollectionId != null) {
          final newNode = await _collectionRepository.getNodeById(
            newCollectionId,
          );
          if (newNode != null) {
            final updatedNewNode = newNode.updateProgress(
              newNode.cachedProgress + quantity,
            );
            await _collectionRepository.updateNode(updatedNewNode);

            if (updatedNewNode.parentId != null) {
              await _aggregationService.recalculateForNode(
                updatedNewNode.parentId!,
              );
            }
          }
        }
      }
    });
  }
}
