import '../../datasources/remote_catalog_datasource.dart';
import '../../entities/remote/api_parameter_blueprint.dart';

/// Use Case to retrieve the dynamic search form schema (blueprints).
/// The UI uses this to render dropdowns or text fields without hardcoding API rules.
class GetSearchBlueprintsUseCase {
  final RemoteCatalogDatasource _remoteDatasource;

  const GetSearchBlueprintsUseCase(this._remoteDatasource);

  Future<List<ApiParameterBlueprint>> call() async {
    return await _remoteDatasource.getSearchBlueprints();
  }
}
