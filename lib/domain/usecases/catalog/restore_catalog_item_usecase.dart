import '../../repositories/catalog_repository.dart';
import '../../repositories/transaction_manager.dart';

/// Use Case for restoring a previously archived (soft-deleted) Catalog Item.
/// It relies on the rich domain model to safely mutate the state back to active.
class RestoreCatalogItemUseCase {
  final CatalogRepository _repository;
  final TransactionManager _transactionManager;

  const RestoreCatalogItemUseCase(this._repository, this._transactionManager);

  Future<void> call(int id) async {
    final item = await _repository.getItemById(id);

    // Fail fast if item no longer exists in the database
    if (item == null) {
      throw Exception('Catalog item with id $id not found.');
    }

    final restoredItem = item.unarchive();

    await _transactionManager.execute(() async {
      await _repository.updateItem(restoredItem);
    });
  }
}
