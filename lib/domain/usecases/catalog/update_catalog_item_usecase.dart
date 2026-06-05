import '../../repositories/catalog_repository.dart';

/// Use Case for updating primitive fields of an existing Catalog Item.
/// It enforces business rules by fetching the current instance,
/// applying changes via copyWith, and saving it back.
class UpdateCatalogItemUseCase {
  final CatalogRepository _repository;

  const UpdateCatalogItemUseCase(this._repository);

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

    await _repository.updateItem(updatedItem);
  }
}
