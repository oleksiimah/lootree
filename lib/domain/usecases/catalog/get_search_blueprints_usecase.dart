import '../../repositories/catalog_discovery_repository.dart';
import '../../entities/search_parameter_blueprint.dart';

/// Use Case to retrieve the dynamic search form schema (blueprints).
/// The UI uses this to render dropdowns or text fields without hardcoding API rules.
class GetSearchBlueprintsUseCase {
  final CatalogDiscoveryRepository _remoteDatasource;

  const GetSearchBlueprintsUseCase(this._remoteDatasource);

  Future<List<SearchParameterBlueprint>> call() async {
    return await _remoteDatasource.getSearchBlueprints();
  }
}
