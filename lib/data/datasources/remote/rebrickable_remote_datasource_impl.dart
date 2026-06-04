import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lootree/data/mappers/remote/rebrickable_minifig_mapper.dart';
import 'package:lootree/data/mappers/remote/rebrickable_part_mapper.dart';
import 'package:lootree/data/mappers/remote/rebrickable_set_mapper.dart';
import 'package:lootree/data/models/remote/rebrickable_minifig_model.dart';
import 'package:lootree/data/models/remote/rebrickable_part_model.dart';
import 'package:lootree/data/models/remote/rebrickable_set_model.dart';
import 'package:lootree/domain/dtos/external_catalog_item.dart';

import '../../../domain/datasources/remote_catalog_datasource.dart';
import '../../../domain/dtos/api_parameter_blueprint.dart';
import '../../../domain/entities/enums.dart';

class RebrickableRemoteDatasourceImpl implements RemoteCatalogDatasource {
  final http.Client _client;
  final String _apiKey;

  static const String _baseUrl = 'https://rebrickable.com/api/v3/lego';

  /// Constructor uses Dependency Injection.
  /// The API key MUST be provided from a secure environment variable manager (.env)
  /// at the time of instantiation, not hardcoded here.
  const RebrickableRemoteDatasourceImpl({
    required http.Client client,
    required String apiKey,
  }) : _client = client,
       _apiKey = apiKey;

  // ==========================================
  // UI SCHEMAS (BLUEPRINTS)
  // ==========================================

  @override
  Future<List<ApiParameterBlueprint>> getSearchBlueprints() async {
    return [
      const ApiParameterBlueprint(
        id: 'item_type',
        label: 'Item Type',
        type: ApiParameterType.dropdown,
        options: {
          'SET': 'Lego Set',
          'MINIFIG': 'Minifigure',
          'PART': 'Individual Part',
        },
      ),
      const ApiParameterBlueprint(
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
  Future<List<ExternalCatalogItem>> searchItems(
    Map<String, String> parameters,
  ) async {
    final type = parameters['item_type'];
    final query = parameters['item_id'];

    if (type == null || query == null || query.isEmpty) {
      return [];
    }

    final items = <ExternalCatalogItem>[];
    // URL-encode user input to safely handle spaces and special characters
    final encodedQuery = Uri.encodeComponent(query);

    // Rebrickable uses the '?search=' query parameter for text search.
    if (type == 'SET') {
      final results = await _getPaginated('/sets/?search=$encodedQuery');
      for (final json in results) {
        // Sets share the exact same JSON structure for search and details,
        // so we reuse the existing RebrickableSetModel
        final model = RebrickableSetModel.fromJson(
          json as Map<String, dynamic>,
        );
        items.add(model.toDomain());
      }
    } else if (type == 'MINIFIG') {
      final results = await _getPaginated('/minifigs/?search=$encodedQuery');
      for (final json in results) {
        // The search endpoint returns flat data (uses 'name', no 'quantity').
        // We map it dynamically to DTO to avoid creating redundant Search Models.
        final map = json as Map<String, dynamic>;
        items.add(
          ExternalCatalogItem(
            apiQuery: 'MINIFIG/${map['set_num']}',
            name: map['name'] as String? ?? 'Unknown Minifigure',
            itemCode: map['set_num'] as String?,
            photoUrl: map['set_img_url'] as String?,
          ),
        );
      }
    } else if (type == 'PART') {
      final results = await _getPaginated('/parts/?search=$encodedQuery');
      for (final json in results) {
        // Parts search returns flat data, without nested 'color' and 'part' objects.
        final map = json as Map<String, dynamic>;
        items.add(
          ExternalCatalogItem(
            apiQuery: 'PART/${map['part_num']}',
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
  Future<List<ExternalCatalogItem>> discoverItems({
    required String itemType,
    required int page,
    required int limit,
    Map<String, String>? filters,
  }) async {
    final items = <ExternalCatalogItem>[];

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
          ExternalCatalogItem(
            apiQuery: 'MINIFIG/${map['set_num']}',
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
          ExternalCatalogItem(
            apiQuery: 'PART/${map['part_num']}',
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
  Future<ExternalCatalogItem?> getItemDetails(String apiQuery) async {
    // Parse the unified apiQuery (Format: TYPE/ID)
    final parts = apiQuery.split('/');
    if (parts.length != 2) return null;

    final type = parts[0];
    final id = parts[1];

    ExternalCatalogItem? baseItem;
    final consistsOfQueries = <String>[];

    // Route the request based on the item type
    if (type == 'SET') {
      final json = await _get('/sets/$id/');
      if (json == null) return null;

      // Map the root object
      final model = RebrickableSetModel.fromJson(json);
      baseItem = model.toDomain(); // Using the mapper we created earlier

      // Fetch relationships (Children)
      consistsOfQueries.addAll(await _fetchSetChildren(id));
    } else if (type == 'MINIFIG') {
      final json = await _get('/minifigs/$id/');
      if (json == null) return null;

      final model = RebrickableInventoryMinifigModel.fromJson(json);
      baseItem = model.toDomain();

      // Minifigs can contain parts
      consistsOfQueries.addAll(await _fetchMinifigChildren(id));
    } else if (type == 'PART') {
      final json = await _get('/parts/$id/');
      if (json == null) return null;

      final model = RebrickableInventoryPartModel.fromJson(json);
      baseItem = model.toDomain();
      // Parts are leaf nodes in Rebrickable, no children to fetch.
    } else {
      return null; // Unknown type
    }

    // Rebuild the item with its fully populated children tree
    return ExternalCatalogItem(
      apiQuery: baseItem.apiQuery,
      name: baseItem.name,
      itemCode: baseItem.itemCode,
      photoUrl: baseItem.photoUrl,
      newPrice: baseItem.newPrice,
      usedPrice: baseItem.usedPrice,
      consistsOfQueries: consistsOfQueries,
      partOfQueries: baseItem
          .partOfQueries, // Parents are usually handled differently or left empty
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

  /// Performs a paginated GET request to Rebrickable and returns the 'results' list.
  /// Uses page_size=1000 to minimize requests for large sets.
  Future<List<dynamic>> _getPaginated(String endpoint) async {
    final separator = endpoint.contains('?') ? '&' : '?';
    final response = await _client.get(
      Uri.parse('$_baseUrl$endpoint${separator}page_size=1000'),
      headers: {'Accept': 'application/json', 'Authorization': 'key $_apiKey'},
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body) as Map<String, dynamic>;
      return data['results'] as List<dynamic>? ?? [];
    }
    return [];
  }

  /// Private helper for discovery requests that handle their own pagination parameters.
  /// Unlike _getPaginated, this does NOT forcibly append page_size=1000.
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

  /// Fetches all minifigs and parts inside a specific Set and returns their apiQueries.
  Future<List<String>> _fetchSetChildren(String setNum) async {
    final queries = <String>[];

    // Get Minifigs
    final minifigsData = await _getPaginated('/sets/$setNum/minifigs/');
    for (final json in minifigsData) {
      final id = json['set_num'] as String?;
      if (id != null) {
        queries.add('MINIFIG/$id');
      }
    }

    // Get Parts
    final partsData = await _getPaginated('/sets/$setNum/parts/');
    for (final json in partsData) {
      final part = json['part'] as Map<String, dynamic>?;
      if (part != null) {
        final id = part['part_num'] as String?;
        if (id != null) {
          queries.add('PART/$id');
        }
      }
    }

    return queries;
  }

  /// Fetches all parts inside a specific Minifigure and returns their apiQueries.
  Future<List<String>> _fetchMinifigChildren(String setNum) async {
    final queries = <String>[];

    final partsData = await _getPaginated('/minifigs/$setNum/parts/');
    for (final json in partsData) {
      final part = json['part'] as Map<String, dynamic>?;
      if (part != null) {
        final id = part['part_num'] as String?;
        if (id != null) {
          queries.add('PART/$id');
        }
      }
    }

    return queries;
  }

  // ==========================================
  // SYNC / BULK OPERATIONS
  // ==========================================

  @override
  Future<List<ExternalCatalogItem>> syncItemsBulk(
    List<String> apiQueries,
  ) async {
    final syncedItems = <ExternalCatalogItem>[];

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
      final results = await _getPaginated('/parts/?part_nums=$joinedIds');

      for (final json in results) {
        final map = json as Map<String, dynamic>;
        syncedItems.add(
          ExternalCatalogItem(
            apiQuery: 'PART/${map['part_num']}',
            name: map['name'] as String? ?? 'Unknown Part',
            itemCode: map['part_num'] as String?,
            photoUrl: map['part_img_url'] as String?,
            consistsOfQueries: const [],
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
