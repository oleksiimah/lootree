import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lootree/data/mappers/remote/rebrickable_minifig_mapper.dart';
import 'package:lootree/data/mappers/remote/rebrickable_set_mapper.dart';
import 'package:lootree/data/models/remote/rebrickable_minifig_model.dart';
import 'package:lootree/data/models/remote/rebrickable_set_model.dart';
import 'package:lootree/data/models/remote/rebrickable_part_model.dart';
import 'package:lootree/data/mappers/remote/rebrickable_part_mapper.dart';
import 'package:lootree/domain/entities/importable_catalog_item.dart';

import '../../../domain/repositories/catalog_discovery_repository.dart';
import '../../../domain/entities/search_parameter_blueprint.dart';
import '../../../domain/entities/enums.dart';

class RebrickableRemoteDatasourceImpl implements CatalogDiscoveryRepository {
  final http.Client _client;
  final String _apiKey;

  static const String _baseUrl = 'https://rebrickable.com/api/v3/lego';

  /// Constructor uses Dependency Injection.
  /// The API key MUST be provided from a secure environment variable manager (.env).
  const RebrickableRemoteDatasourceImpl({
    required this._client,
    required this._apiKey,
  });

  // ==========================================
  // UI SCHEMAS (BLUEPRINTS)
  // ==========================================

  @override
  Future<List<SearchParameterBlueprint>> getSearchBlueprints() async {
    return [
      const SearchParameterBlueprint(
        id: 'item_type',
        label: 'Item Type',
        type: ApiParameterType.dropdown,
        options: {
          'SET': 'Lego Set',
          'MINIFIG': 'Minifigure',
          'PART': 'Individual Part',
        },
      ),
      const SearchParameterBlueprint(
        id: 'item_id',
        label: 'Item Number / ID',
        type: ApiParameterType.text,
      ),
    ];
  }

  // ==========================================
  // READ / SEARCH
  // ==========================================

  @override
  Future<List<ImportableCatalogItem>> searchItems(
    Map<String, String> parameters,
  ) async {
    final type = parameters['item_type'];
    final query = parameters['item_id'];

    if (type == null || query == null || query.isEmpty) {
      return [];
    }

    final items = <ImportableCatalogItem>[];
    // URL-encode user input to safely handle spaces and special characters
    final encodedQuery = Uri.encodeComponent(query);

    // Rebrickable uses the '?search=' query parameter for text search.
    if (type == 'SET') {
      final results = await _fetchAllPages('/sets/?search=$encodedQuery');
      for (final json in results) {
        // Sets share the exact same JSON structure for search and details,
        // so we reuse the existing RebrickableSetModel
        final model = RebrickableSetModel.fromJson(
          json as Map<String, dynamic>,
        );
        items.add(model.toDomain());
      }
    } else if (type == 'MINIFIG') {
      final results = await _fetchAllPages('/minifigs/?search=$encodedQuery');
      for (final json in results) {
        // The search endpoint returns flat data (uses 'name', no 'quantity').
        // We map it dynamically to DTO to avoid creating redundant Search Models.
        final map = json as Map<String, dynamic>;
        items.add(
          ImportableCatalogItem(
            sourceReference: 'MINIFIG/${map['set_num']}',
            name: map['name'] as String? ?? 'Unknown Minifigure',
            itemCode: map['set_num'] as String?,
            photoUrl: map['set_img_url'] as String?,
          ),
        );
      }
    } else if (type == 'PART') {
      final results = await _fetchAllPages('/parts/?search=$encodedQuery');
      for (final json in results) {
        // Parts search returns flat data, without nested 'color' and 'part' objects.
        final map = json as Map<String, dynamic>;
        items.add(
          ImportableCatalogItem(
            sourceReference: 'PART/${map['part_num']}',
            name: map['name'] as String? ?? 'Unknown Part',
            itemCode: map['part_num'] as String?,
            photoUrl: map['part_img_url'] as String?,
          ),
        );
      }
    }

    return items;
  }

  @override
  Future<List<ImportableCatalogItem>> discoverItems({
    required String itemType,
    required int page,
    required int limit,
    Map<String, String>? filters,
  }) async {
    final items = <ImportableCatalogItem>[];

    // Build the query string
    final queryParams = <String>[];
    queryParams.add('page=$page');
    queryParams.add('page_size=$limit');

    if (filters != null) {
      filters.forEach((key, value) {
        queryParams.add('$key=${Uri.encodeComponent(value)}');
      });
    }

    final queryString = queryParams.join('&');

    // Route request based on type and parse flat responses
    if (itemType == 'SET') {
      final results = await _getPaginatedWithQuery('/sets/?$queryString');
      for (final json in results) {
        final model = RebrickableSetModel.fromJson(
          json as Map<String, dynamic>,
        );
        items.add(model.toDomain());
      }
    } else if (itemType == 'MINIFIG') {
      final results = await _getPaginatedWithQuery('/minifigs/?$queryString');
      for (final json in results) {
        final map = json as Map<String, dynamic>;
        items.add(
          ImportableCatalogItem(
            sourceReference: 'MINIFIG/${map['set_num']}',
            name: map['name'] as String? ?? 'Unknown Minifigure',
            itemCode: map['set_num'] as String?,
            photoUrl: map['set_img_url'] as String?,
          ),
        );
      }
    } else if (itemType == 'PART') {
      final results = await _getPaginatedWithQuery('/parts/?$queryString');
      for (final json in results) {
        final map = json as Map<String, dynamic>;
        items.add(
          ImportableCatalogItem(
            sourceReference: 'PART/${map['part_num']}',
            name: map['name'] as String? ?? 'Unknown Part',
            itemCode: map['part_num'] as String?,
            photoUrl: map['part_img_url'] as String?,
          ),
        );
      }
    }

    return items;
  }

  @override
  Future<ImportableCatalogItem?> getItemDetails(String apiQuery) async {
    //  Parse the unified apiQuery (Format: TYPE/ID)
    final parts = apiQuery.split('/');
    if (parts.length != 2) return null;

    final type = parts[0];
    final id = parts[1];

    ImportableCatalogItem? baseItem;
    final Map<String, int> consistsOf = {};

    // Route the request based on the item type
    if (type == 'SET') {
      final json = await _get('/sets/$id/');
      if (json == null) return null;

      final model = RebrickableSetModel.fromJson(json);
      baseItem = model.toDomain();

      // Fetch relationships (Children as Map<String, int>)
      consistsOf.addAll(await _fetchSetChildren(id));
    } else if (type == 'MINIFIG') {
      final json = await _get('/minifigs/$id/');
      if (json == null) return null;

      final model = RebrickableInventoryMinifigModel.fromJson(json);
      baseItem = model.toDomain();

      // Minifigs can contain parts
      consistsOf.addAll(await _fetchMinifigChildren(id));
    } else if (type == 'PART') {
      final json = await _get('/parts/$id/');
      if (json == null) return null;

      final model = RebrickablePartModel.fromJson(json);
      baseItem = model.toDomain();
    } else {
      return null;
    }

    // Rebuild the item with the populated Map
    return ImportableCatalogItem(
      sourceReference: baseItem.sourceReference,
      name: baseItem.name,
      itemCode: baseItem.itemCode,
      photoUrl: baseItem.photoUrl,
      newPrice: baseItem.newPrice,
      usedPrice: baseItem.usedPrice,
      consistsOfQueries: consistsOf,
      partOfQueries: baseItem.partOfQueries,
    );
  }

  // ==========================================
  // PRIVATE HTTP HELPERS
  // ==========================================

  /// Performs a standard GET request to Rebrickable and returns a JSON map.
  Future<Map<String, dynamic>?> _get(String endpoint) async {
    final response = await _client.get(
      Uri.parse('$_baseUrl$endpoint'),
      headers: {'Accept': 'application/json', 'Authorization': 'key $_apiKey'},
    );

    if (response.statusCode == 200) {
      return json.decode(response.body) as Map<String, dynamic>;
    }
    return null;
  }

  /// Fetches all pages of a paginated endpoint by following the 'next' URL.
  Future<List<dynamic>> _fetchAllPages(String initialEndpoint) async {
    final allResults = <dynamic>[];
    String? nextUrl = '$_baseUrl$initialEndpoint';

    // Append page_size=1000 for maximum batch efficiency if not present
    if (!nextUrl.contains('page_size=')) {
      final separator = nextUrl.contains('?') ? '&' : '?';
      nextUrl = '$nextUrl${separator}page_size=1000';
    }

    while (nextUrl != null) {
      final response = await _client.get(
        Uri.parse(nextUrl),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'key $_apiKey',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;

        final results = data['results'] as List<dynamic>? ?? [];
        allResults.addAll(results);

        // Rebrickable provides the full URL for the next page, or null if it's the end
        nextUrl = data['next'] as String?;

        // RATE LIMIT FIX: Add delay if there is another page to fetch
        if (nextUrl != null) {
          await Future.delayed(const Duration(seconds: 1));
        }
      } else {
        // Exit loop on API failure to prevent infinite loops
        break;
      }
    }

    return allResults;
  }

  /// Used for explicit discovery pagination managed by the Presentation layer.
  Future<List<dynamic>> _getPaginatedWithQuery(String endpoint) async {
    final response = await _client.get(
      Uri.parse('$_baseUrl$endpoint'),
      headers: {'Accept': 'application/json', 'Authorization': 'key $_apiKey'},
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body) as Map<String, dynamic>;
      return data['results'] as List<dynamic>? ?? [];
    }
    return [];
  }

  // ==========================================
  // PRIVATE RELATIONSHIP HELPERS
  // ==========================================

  /// Fetches all minifigs and parts inside a specific Set and returns a map of {apiQuery: quantity}.
  Future<Map<String, int>> _fetchSetChildren(String setNum) async {
    final compositions = <String, int>{};

    // Get Minifigs
    final minifigsData = await _fetchAllPages('/sets/$setNum/minifigs/');
    for (final json in minifigsData) {
      final id = json['set_num'] as String?;
      final quantity = json['quantity'] as int? ?? 1;
      if (id != null) {
        final query = 'MINIFIG/$id';
        compositions[query] = (compositions[query] ?? 0) + quantity;
      }
    }

    // Add delay between the two separate relation fetches to respect API limits
    await Future.delayed(const Duration(seconds: 1));

    // Get Parts
    final partsData = await _fetchAllPages('/sets/$setNum/parts/');
    for (final json in partsData) {
      final part = json['part'] as Map<String, dynamic>?;
      final quantity = json['quantity'] as int? ?? 1;
      if (part != null) {
        final id = part['part_num'] as String?;
        if (id != null) {
          final query = 'PART/$id';
          compositions[query] = (compositions[query] ?? 0) + quantity;
        }
      }
    }

    return compositions;
  }

  /// Fetches all parts inside a specific Minifigure and returns a map of {apiQuery: quantity}.
  Future<Map<String, int>> _fetchMinifigChildren(String setNum) async {
    final compositions = <String, int>{};

    final partsData = await _fetchAllPages('/minifigs/$setNum/parts/');
    for (final json in partsData) {
      final part = json['part'] as Map<String, dynamic>?;
      final quantity = json['quantity'] as int? ?? 1;
      if (part != null) {
        final id = part['part_num'] as String?;
        if (id != null) {
          final query = 'PART/$id';
          compositions[query] = (compositions[query] ?? 0) + quantity;
        }
      }
    }

    return compositions;
  }

  // ==========================================
  // SYNC / BULK OPERATIONS
  // ==========================================

  @override
  Future<List<ImportableCatalogItem>> syncItemsBulk(
    List<String> apiQueries,
  ) async {
    final syncedItems = <ImportableCatalogItem>[];
    final partIds = <String>[];
    final complexQueries = <String>[]; // SETs and MINIFIGs

    // Separate queries by type to optimize network calls
    for (final query in apiQueries) {
      if (query.startsWith('PART/')) {
        partIds.add(query.split('/')[1]);
      } else {
        complexQueries.add(query);
      }
    }

    // Process Complex Items (Sets, Minifigs) sequentially to respect rate limits
    // Rebrickable allows ~1 request per second.
    for (final query in complexQueries) {
      // Re-use our existing detail fetcher
      final item = await getItemDetails(query);
      if (item != null) {
        syncedItems.add(item);
      }
      // Delay to prevent HTTP 429 Throttling IP Bans
      await Future.delayed(const Duration(seconds: 1));
    }

    // Process Parts in chunks (Bulk Fetch)
    // The API explicitly supports ?part_nums=A,B,C for parts.
    const chunkSize = 50;

    for (var i = 0; i < partIds.length; i += chunkSize) {
      // Create a slice of up to 50 IDs
      final chunk = partIds.sublist(
        i,
        i + chunkSize > partIds.length ? partIds.length : i + chunkSize,
      );

      final joinedIds = chunk.join(',');

      // Perform one bulk request for 50 parts
      final results = await _fetchAllPages('/parts/?part_nums=$joinedIds');

      for (final json in results) {
        final map = json as Map<String, dynamic>;
        syncedItems.add(
          ImportableCatalogItem(
            sourceReference: 'PART/${map['part_num']}',
            name: map['name'] as String? ?? 'Unknown Part',
            itemCode: map['part_num'] as String?,
            photoUrl: map['part_img_url'] as String?,
            consistsOfQueries: const {},
            partOfQueries: const [],
          ),
        );
      }

      // Add a small delay between chunk requests, unless it's the last chunk
      if (i + chunkSize < partIds.length) {
        await Future.delayed(const Duration(seconds: 1));
      }
    }

    return syncedItems;
  }
}
