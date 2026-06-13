import '../../entities/inventory_item.dart';
import '../../entities/enums.dart';
import '../../repositories/collection_repository.dart';
import '../../repositories/inventory_repository.dart';
import '../../repositories/transaction_manager.dart';
import '../../services/collection_aggregation_service.dart';

class CreateInventoryItemUseCase {
  final InventoryRepository _inventoryRepository;
  final CollectionRepository _collectionRepository;
  final CollectionAggregationService _aggregationService;
  final TransactionManager _transactionManager;

  const CreateInventoryItemUseCase(
    this._inventoryRepository,
    this._collectionRepository,
    this._aggregationService,
    this._transactionManager,
  );

  Future<int> call({
    required int catalogId,
    required String catalogName,
    String? catalogItemCode,
    int? collectionId,
    int? parentId,
    int quantity = 1,
    LifecycleStatus? status,
    int? actualPurchasePrice,
    int? actualSellPrice,
  }) async {
    final newItem = InventoryItem(
      catalogId: catalogId,
      catalogName: catalogName,
      catalogItemCode: catalogItemCode,
      collectionId: collectionId,
      parentId: parentId,
      quantity: quantity,
      status: status,
      actualPurchasePrice: actualPurchasePrice,
      actualSellPrice: actualSellPrice,
    );

    return await _transactionManager.execute(() async {
      final newId = await _inventoryRepository.createItem(newItem);

      if (collectionId != null) {
        final node = await _collectionRepository.getNodeById(collectionId);
        if (node != null) {
          final updatedNode = node.updateProgress(
            node.cachedProgress + quantity,
          );
          await _collectionRepository.updateNode(updatedNode);

          if (updatedNode.parentId != null) {
            await _aggregationService.recalculateForNode(updatedNode.parentId!);
          }
        }
      }

      return newId;
    });
  }
}
