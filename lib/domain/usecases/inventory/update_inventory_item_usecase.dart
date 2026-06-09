import '../../entities/inventory_item.dart';
import '../../entities/enums.dart';
import '../../repositories/inventory_repository.dart';
import '../../repositories/transaction_manager.dart';

/// Use Case for updating an existing inventory item.
///
/// Orchestrates the update process, including status validation
/// against parent/child relationships and auto-deletion (ghosting)
/// if the item belongs to a complete set and loses its specific detailing.
class UpdateInventoryItemUseCase {
  final InventoryRepository _repository;
  final TransactionManager _transactionManager;

  const UpdateInventoryItemUseCase(this._repository, this._transactionManager);

  Future<void> call({
    required int id,
    int? quantity,
    LifecycleStatus? status,
    bool setStatusToNull = false,
    int? actualPurchasePrice,
    int? actualSellPrice,
    String? conditionNotes,
    bool? isComplete,
  }) async {
    await _transactionManager.execute(() async {
      final item = await _repository.getItemById(id);
      if (item == null) {
        throw Exception('Inventory item with id $id not found.');
      }

      InventoryItem updatedItem = item.copyWith(
        quantity: quantity,
        actualPurchasePrice: actualPurchasePrice,
        actualSellPrice: actualSellPrice,
        conditionNotes: conditionNotes,
        isComplete: isComplete,
        updatedAt: DateTime.now(),
      );

      if (setStatusToNull || status != null) {
        final hasActiveParent = item.parentId != null
            ? await _repository.hasDefinedStatus(item.parentId!)
            : false;

        final hasActiveChildren = item.childrenCount > 0
            ? await _repository.hasChildWithStatus(item.id!)
            : false;

        // Validation happens in the domain service layer (Use Case)
        if (hasActiveParent || hasActiveChildren) {
          throw Exception(
            'Cannot change status: child or parent item has a defined status.',
          );
        }

        updatedItem = updatedItem.changeStatus(setStatusToNull ? null : status);
      }

      // Auto-delete (ghosting) process
      if (updatedItem.parentId != null && !updatedItem.hasDetailing) {
        final parent = await _repository.getItemById(updatedItem.parentId!);

        if (parent != null && parent.isComplete) {
          await _repository.deleteItems([updatedItem.id!]);
          return;
        }
      }

      await _repository.updateItem(updatedItem);
    });
  }
}
