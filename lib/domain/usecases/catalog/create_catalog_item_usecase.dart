import '../../entities/local/catalog_item.dart';
import '../../repositories/catalog_repository.dart';
import '../../repositories/transaction_manager.dart';

/// Use Case for saving a newly created custom catalog item locally.
/// It links children and parents using existing local database IDs.
class CreateCatalogItemUseCase {
  final CatalogRepository _repository;
  final TransactionManager _transactionManager;

  const CreateCatalogItemUseCase(this._repository, this._transactionManager);

  Future<int> call({
    required CatalogItem item,
    // Maps local child ID to quantity
    Map<int, int> consistsOfLocalIds = const {},
    // Maps local parent ID to quantity
    Map<int, int> partOfLocalIds = const {},
  }) async {
    return await _transactionManager.execute(() async {
      final newItemId = await _repository.createItem(item);

      // Process all children
      for (final entry in consistsOfLocalIds.entries) {
        final childId = entry.key;
        final quantity = entry.value;

        if (quantity < 1) {
          throw ArgumentError('Quantity must be at least 1.');
        }
        if (newItemId == childId) {
          throw ArgumentError('An item cannot be a child of itself.');
        }

        await _repository.addComposition(
          parentId: newItemId,
          childId: childId,
          quantity: quantity,
        );
      }

      // Process all parents
      for (final entry in partOfLocalIds.entries) {
        final parentId = entry.key;
        final quantity = entry.value;

        if (quantity < 1) {
          throw ArgumentError('Quantity must be at least 1.');
        }
        if (parentId == newItemId) {
          throw ArgumentError('An item cannot be a child of itself.');
        }

        await _repository.addComposition(
          parentId: parentId,
          childId: newItemId,
          quantity: quantity,
        );
      }

      return newItemId;
    });
  }
}
