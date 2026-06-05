import '../../entities/local/catalog_item.dart';
import '../../repositories/catalog_repository.dart';

/// Use Case for retrieving the base details of a specific Catalog Item.
/// This intentionally retrieves ONLY primitive fields (name, prices, images)
/// to ensure the initial screen load is instantaneous.
class GetCatalogItemByIdUseCase {
  final CatalogRepository _repository;

  const GetCatalogItemByIdUseCase(this._repository);

  /// Executes the use case.
  /// Returns null if the item with the provided [id] no longer exists in the DB.
  Future<CatalogItem?> call(int id) async {
    return await _repository.getItemById(id);
  }
}
