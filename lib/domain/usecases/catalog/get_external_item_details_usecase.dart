import '../../datasources/remote_catalog_datasource.dart';
import '../../entities/remote/external_catalog_item.dart';

/// Use Case for fetching exhaustive details of an item from the external API.
/// This is used to pre-fill the "Create Item" form in the UI, allowing the user
/// to review and edit the data before explicitly saving it to the local database.
class GetExternalItemDetailsUseCase {
  final RemoteCatalogDatasource _remoteDatasource;

  const GetExternalItemDetailsUseCase(this._remoteDatasource);

  /// [apiQuery] - The unique identifier from the API (e.g., 'SET/71711-1').
  Future<ExternalCatalogItem?> call(String apiQuery) async {
    return await _remoteDatasource.getItemDetails(apiQuery);
  }
}
