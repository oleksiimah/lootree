import '../../entities/catalog_item.dart';
import '../../repositories/catalog_repository.dart';

/// Use Case for retrieving a paginated list of catalog items.
/// Supports advanced filtering and sorting parameters.
class GetCatalogItemsUseCase {
  final CatalogRepository _repository;

  const GetCatalogItemsUseCase(this._repository);

  Future<List<CatalogItem>> call({
    required int offset,
    required int limit,
    CatalogFilter? filter,
    CatalogSort? sort,
  }) async {
    return await _repository.getCatalogItems(
      offset: offset,
      limit: limit,
      filter: filter,
      sort: sort,
    );
  }
}
