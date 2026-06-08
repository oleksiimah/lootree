import '../../entities/inventory_item.dart';
import '../../entities/enums.dart';
import '../../repositories/inventory_repository.dart';
import '../../repositories/transaction_manager.dart';

/// Use Case for explicitly instantiating a previously implicit (ghost) child item.
/// This allows adding specific detailing (status, notes) to a part of a complete container
/// without breaking the container's completeness.
class DetailInventoryItemUseCase {
  final InventoryRepository _repository;
  final TransactionManager _transactionManager;

  const DetailInventoryItemUseCase(this._repository, this._transactionManager);

  Future<int> call({
    required int parentId,
    required int catalogId,
    required String catalogName,
    String? catalogItemCode,
    int quantity = 1,
    LifecycleStatus? status,
    String? conditionNotes,
  }) async {
    return await _transactionManager.execute(() async {
      final parent = await _repository.getItemById(parentId);

      if (parent == null) {
        throw Exception('Parent inventory item not found.');
      }

      final newItem = InventoryItem(
        catalogId: catalogId,
        catalogName: catalogName,
        catalogItemCode: catalogItemCode,
        parentId: parentId,
        quantity: quantity,
        status: status,
        conditionNotes: conditionNotes,
        isComplete: true, // A single extracted part is complete by default
      );

      // We create the explicit child. The parent's isComplete flag remains true
      // because the part is still physically inside it, it just gained explicit user data.
      return await _repository.createItem(newItem);
    });
  }
}
