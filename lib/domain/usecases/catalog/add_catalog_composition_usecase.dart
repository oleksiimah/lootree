import '../../repositories/catalog_repository.dart';
import '../../repositories/transaction_manager.dart';

/// Use Case for manually linking an existing child item to a parent item.
/// Useful for creating custom bundles or modifying incomplete imports.
class AddCatalogCompositionUseCase {
  final CatalogRepository _repository;
  final TransactionManager _transactionManager;

  const AddCatalogCompositionUseCase(
    this._repository,
    this._transactionManager,
  );

  Future<void> call({
    required int parentId,
    required int childId,
    int quantity = 1,
  }) async {
    // Fail fast for illogical relationships
    if (parentId == childId) {
      throw ArgumentError('An item cannot be a child of itself.');
    }
    if (quantity < 1) {
      throw ArgumentError('Quantity must be at least 1.');
    }

    await _transactionManager.execute(() async {
      await _repository.addComposition(
        parentId: parentId,
        childId: childId,
        quantity: quantity,
      );
    });
  }
}
