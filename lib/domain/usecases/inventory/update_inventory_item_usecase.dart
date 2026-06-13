import '../../entities/inventory_item.dart';
import '../../entities/enums.dart';
import '../../repositories/inventory_repository.dart';
import '../../repositories/transaction_manager.dart';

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

        if (hasActiveParent || hasActiveChildren) {
          throw Exception(
            'Cannot change status: child or parent item has a defined status.',
          );
        }

        updatedItem = updatedItem.changeStatus(setStatusToNull ? null : status);
      }

      if (updatedItem.isComplete && !item.isComplete) {
        int offset = 0;
        bool hasMore = true;
        final childIdsToDelete = <int>[];

        while (hasMore) {
          final children = await _repository.getInventoryItems(
            offset: offset,
            limit: 500,
            filter: InventoryFilter(parentId: updatedItem.id),
          );
          if (children.isEmpty) break;

          for (final child in children) {
            if (!child.hasDetailing && child.id != null) {
              childIdsToDelete.add(child.id!);
            }
          }
          if (children.length < 500) {
            hasMore = false;
          } else {
            offset += 500;
          }
        }

        if (childIdsToDelete.isNotEmpty) {
          await _repository.deleteItems(childIdsToDelete);
        }
      }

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
