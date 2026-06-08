import 'package:lootree/domain/entities/search_parameter_blueprint.dart';
import 'package:lootree/domain/entities/importable_catalog_item.dart';

abstract class CatalogDiscoveryRepository {
  // ==========================================
  // UI SCHEMAS (BLUEPRINTS)
  // ==========================================

  /// Retrieves a list of parameter blueprints required by this specific API.
  /// The Presentation layer uses this schema to dynamically generate UI forms
  /// (e.g., dropdowns for Themes, text fields for IDs) without hardcoding them.
  Future<List<SearchParameterBlueprint>> getSearchBlueprints();

  // ==========================================
  // READ / SEARCH
  // ==========================================

  /// Searches the external catalog using a map of user-provided parameters.
  /// The [parameters] map keys must strictly match the IDs provided by [getSearchBlueprints].
  /// Returns a list of items matching the criteria, typically omitting deep relationship loads.
  Future<List<ImportableCatalogItem>> searchItems(
    Map<String, String> parameters,
  );

  /// Discovers items based on specific API filters (e.g., theme, year) with pagination.
  /// Used for "fetch latest/new items" functionality.
  /// [itemType] defines the endpoint (e.g., 'SET', 'MINIFIG').
  /// [page] is 1-indexed. [limit] defines page_size.
  Future<List<ImportableCatalogItem>> discoverItems({
    required String itemType,
    required int page,
    required int limit,
    Map<String, String>? filters,
  });

  /// Fetches exhaustive details for a single item using its unique [apiQuery].
  /// The implementation MUST also retrieve and map the relative paths of its
  /// children and parents into [ImportableCatalogItem.consistsOfQueries] and [partOfQueries].
  Future<ImportableCatalogItem?> getItemDetails(String apiQuery);

  // ==========================================
  // SYNC / BULK OPERATIONS
  // ==========================================

  /// Fetches updated data (such as current market prices) for multiple items.
  /// The implementation MUST handle chunking, rate-limiting, and delays internally,
  /// returning the aggregated list only when the entire batch is successfully processed.
  Future<List<ImportableCatalogItem>> syncItemsBulk(List<String> apiQueries);
}
