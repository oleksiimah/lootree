import '../../repositories/catalog_repository.dart';
import '../../repositories/transaction_manager.dart';
import '../../services/catalog_propagation_service.dart';

/// Use Case for updating primitive fields of an existing Catalog Item.
/// It enforces business rules, saves the item, and ensures that denormalized
/// data (like prices and names) are propagated across the system.
class UpdateCatalogItemUseCase {
  final CatalogRepository _repository;
  final CatalogPropagationService _propagationService;
  final TransactionManager _transactionManager;

  const UpdateCatalogItemUseCase(
    this._repository,
    this._propagationService,
    this._transactionManager,
  );

  Future<void> call({
    required int id,
    String? name,
    String? itemCode,
    String? photoUrl,
    String? apiQuery,
    List<String>? tags,
    int? defaultPurchasePrice,
    int? defaultSellPrice,
  }) async {
    final item = await _repository.getItemById(id);

    if (item == null) {
      throw Exception('Catalog item with id $id not found.');
    }

    final updatedItem = item.copyWith(
      name: name,
      itemCode: itemCode,
      photoUrl: photoUrl,
      apiQuery: apiQuery,
      tags: tags,
      defaultPurchasePrice: defaultPurchasePrice,
      defaultSellPrice: defaultSellPrice,
      updatedAt: DateTime.now(),
    );

    // Atomically save the item and propagate changes to other domains
    await _transactionManager.execute(() async {
      await _repository.updateItem(updatedItem);
      await _propagationService.propagate([updatedItem]);
    });
  }
}
