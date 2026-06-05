import '../../repositories/catalog_repository.dart';
import '../../repositories/transaction_manager.dart';

/// Use Case for removing a link between a parent and a child item.
/// This does not delete the items themselves, only their relationship.
class RemoveCatalogCompositionUseCase {
  final CatalogRepository _repository;
  final TransactionManager _transactionManager;

  const RemoveCatalogCompositionUseCase(
    this._repository,
    this._transactionManager,
  );

  Future<void> call(int compositionId) async {
    await _transactionManager.execute(() async {
      await _repository.removeComposition(compositionId);
    });
  }
}
