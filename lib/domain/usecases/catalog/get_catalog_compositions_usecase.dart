import '../../entities/local/catalog_composition.dart';
import '../../repositories/catalog_repository.dart';

/// Use Case for retrieving the relationships of a specific Catalog Item.
/// Used to lazily load the "Consists Of" (Children) and "Part Of" (Parents) lists
/// with optional filtering and sorting support.
class GetCatalogCompositionsUseCase {
  final CatalogRepository _repository;

  const GetCatalogCompositionsUseCase(this._repository);

  Future<List<CatalogComposition>> call({
    required int itemId,
    required bool asParent,
    required int offset,
    required int limit,
    CatalogFilter? filter,
    CatalogSort? sort,
  }) async {
    return await _repository.getCompositions(
      itemId: itemId,
      asParent: asParent,
      offset: offset,
      limit: limit,
      filter: filter,
      sort: sort,
    );
  }
}
