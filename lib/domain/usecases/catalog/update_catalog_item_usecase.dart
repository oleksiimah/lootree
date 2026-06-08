import '../../repositories/catalog_repository.dart';
import '../../repositories/transaction_manager.dart';

/// Use Case for updating primitive fields of an existing Catalog Item.
/// It enforces business rules by fetching the current instance,
/// applying changes via copyWith, and saving it back.
class UpdateCatalogItemUseCase {
  final CatalogRepository _repository;
  final TransactionManager _transactionManager;

  const UpdateCatalogItemUseCase(this._repository, this._transactionManager);

  Future<void> call({
    required int id,
    String? name,
    List<String>? tags,
    int? defaultPurchasePrice,
    int? defaultSellPrice,
  }) async {
    final item = await _repository.getItemById(id);

    // Fail fast if item no longer exists
    if (item == null) {
      throw Exception('Catalog item with id $id not found.');
    }

    final updatedItem = item.copyWith(
      name: name,
      tags: tags,
      defaultPurchasePrice: defaultPurchasePrice,
      defaultSellPrice: defaultSellPrice,
      updatedAt: DateTime.now(),
    );

    await _transactionManager.execute(() async {
      await _repository.updateItem(updatedItem);
    });
  }
}
