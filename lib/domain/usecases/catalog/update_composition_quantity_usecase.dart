import '../../repositories/catalog_repository.dart';
import '../../repositories/transaction_manager.dart';

/// Use Case for updating the quantity of an existing catalog composition.
/// Ensures the quantity adheres to business rules before updating.
class UpdateCompositionQuantityUseCase {
  final CatalogRepository _repository;
  final TransactionManager _transactionManager;

  const UpdateCompositionQuantityUseCase(
    this._repository,
    this._transactionManager,
  );

  Future<void> call({
    required int compositionId,
    required int newQuantity,
  }) async {
    // Fail fast for invalid quantity
    if (newQuantity < 1) {
      throw ArgumentError('Quantity must be at least 1.');
    }

    await _transactionManager.execute(() async {
      await _repository.updateCompositionQuantity(
        compositionId: compositionId,
        newQuantity: newQuantity,
      );
    });
  }
}
