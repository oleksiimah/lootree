import '../../datasources/remote_catalog_datasource.dart';
import '../../entities/remote/external_catalog_item.dart';

/// Use Case for searching items in the external catalog API.
/// Returns a flat list of DTOs (usually containing just name, image, and ID).
class SearchExternalItemsUseCase {
  final RemoteCatalogDatasource _remoteDatasource;

  const SearchExternalItemsUseCase(this._remoteDatasource);

  /// [parameters] keys must match the IDs from [ApiParameterBlueprint].
  Future<List<ExternalCatalogItem>> call(Map<String, String> parameters) async {
    return await _remoteDatasource.searchItems(parameters);
  }
}
