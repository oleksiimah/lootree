import '../../repositories/catalog_discovery_repository.dart';
import '../../entities/importable_catalog_item.dart';

/// Use Case for searching items in the external catalog API.
/// Returns a flat list of DTOs (usually containing just name, image, and ID).
class SearchExternalItemsUseCase {
  final CatalogDiscoveryRepository _remoteDatasource;

  const SearchExternalItemsUseCase(this._remoteDatasource);

  /// [parameters] keys must match the IDs from [SearchParameterBlueprint].
  Future<List<ImportableCatalogItem>> call(
    Map<String, String> parameters,
  ) async {
    return await _remoteDatasource.searchItems(parameters);
  }
}
