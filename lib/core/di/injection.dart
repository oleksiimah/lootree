import 'package:path_provider/path_provider.dart';
import 'package:isar_community/isar.dart';
import 'package:http/http.dart' as http;

// Models
import '../../../data/models/local/catalog_composition_model.dart';
import '../../../data/models/local/catalog_item_model.dart';
import '../../../data/models/local/collection_node_model.dart';
import '../../../data/models/local/inventory_item_model.dart';

// Data Layer
import '../../../data/repositories/isar_catalog_repository.dart';
import '../../../data/repositories/isar_collection_repository.dart';
import '../../../data/repositories/isar_inventory_repository.dart';
import '../../../data/repositories/isar_transaction_manager.dart';
import '../../data/datasources/remote/rebrickable_remote_datasource_impl.dart';

// Domain Services
import '../../../domain/services/catalog_propagation_service.dart';
import '../../../domain/services/collection_aggregation_service.dart';

// Domain UseCases - Catalog
import '../../../domain/usecases/catalog/sync_external_item_usecase.dart';
import '../../../domain/usecases/catalog/get_catalog_item_by_id_usecase.dart';
import '../../../domain/usecases/catalog/get_catalog_items_usecase.dart';
import '../../../domain/usecases/catalog/import_new_catalog_items_usecase.dart';
import '../../../domain/usecases/catalog/get_catalog_compositions_usecase.dart';
import '../../../domain/usecases/catalog/create_catalog_item_usecase.dart';
import '../../../domain/usecases/catalog/update_catalog_item_usecase.dart';
import '../../../domain/usecases/catalog/get_search_blueprints_usecase.dart';
import '../../../domain/usecases/catalog/delete_catalog_items_usecase.dart';
import '../../../domain/usecases/catalog/refresh_catalog_items_usecase.dart';
import '../../../domain/usecases/catalog/get_external_item_details_usecase.dart';

// Domain UseCases - Inventory
import '../../../domain/usecases/inventory/get_inventory_items_usecase.dart';
import '../../../domain/usecases/inventory/get_inventory_item_by_id_usecase.dart';
import '../../../domain/usecases/inventory/refresh_inventory_catalog_data_usecase.dart';
import '../../../domain/usecases/inventory/create_inventory_item_usecase.dart';
import '../../../domain/usecases/inventory/update_inventory_item_usecase.dart';
import '../../../domain/usecases/inventory/delete_inventory_items_usecase.dart';
import '../../../domain/usecases/inventory/detail_inventory_item_usecase.dart';

// Domain UseCases - Collection
import '../../../domain/usecases/collection/get_collection_nodes_usecase.dart';
import '../../../domain/usecases/collection/get_collection_node_by_id_usecase.dart';
import '../../../domain/usecases/collection/create_collection_node_usecase.dart';
import '../../../domain/usecases/collection/update_collection_node_usecase.dart';
import '../../../domain/usecases/collection/delete_collection_nodes_usecase.dart';
import '../../../domain/usecases/collection/move_collection_node_usecase.dart';

/// Container for all global dependencies required to start the app.
class AppDependencies {
  // Catalog
  final SyncExternalItemUseCase syncUseCase;
  final GetCatalogItemsUseCase getCatalogItemsUseCase;
  final GetCatalogItemByIdUseCase getCatalogItemByIdUseCase;
  final ImportNewCatalogItemsUseCase importNewCatalogItemsUseCase;
  final GetCatalogCompositionsUseCase getCatalogCompositionsUseCase;
  final DeleteCatalogItemsUseCase deleteCatalogItemsUseCase;
  final CreateCatalogItemUseCase createCatalogItemUseCase;
  final UpdateCatalogItemUseCase updateCatalogItemUseCase;
  final GetSearchBlueprintsUseCase getSearchBlueprintsUseCase;
  final RefreshCatalogItemsUseCase refreshCatalogItemsUseCase;
  final GetExternalItemDetailsUseCase getExternalItemDetailsUseCase;

  // Inventory
  final GetInventoryItemsUseCase getInventoryItemsUseCase;
  final GetInventoryItemByIdUseCase getInventoryItemByIdUseCase;
  final RefreshInventoryCatalogDataUseCase refreshInventoryCatalogDataUseCase;
  final CreateInventoryItemUseCase createInventoryItemUseCase;
  final UpdateInventoryItemUseCase updateInventoryItemUseCase;
  final DeleteInventoryItemsUseCase deleteInventoryItemsUseCase;
  final DetailInventoryItemUseCase detailInventoryItemUseCase;

  // Collection
  final GetCollectionNodesUseCase getCollectionNodesUseCase;
  final GetCollectionNodeByIdUseCase getCollectionNodeByIdUseCase;
  final CreateCollectionNodeUseCase createCollectionNodeUseCase;
  final UpdateCollectionNodeUseCase updateCollectionNodeUseCase;
  final DeleteCollectionNodesUseCase deleteCollectionNodesUseCase;
  final MoveCollectionNodeUseCase moveCollectionNodeUseCase;

  const AppDependencies({
    required this.syncUseCase,
    required this.getCatalogItemsUseCase,
    required this.getCatalogItemByIdUseCase,
    required this.importNewCatalogItemsUseCase,
    required this.getCatalogCompositionsUseCase,
    required this.deleteCatalogItemsUseCase,
    required this.createCatalogItemUseCase,
    required this.updateCatalogItemUseCase,
    required this.getSearchBlueprintsUseCase,
    required this.refreshCatalogItemsUseCase,
    required this.getExternalItemDetailsUseCase,

    required this.getInventoryItemsUseCase,
    required this.getInventoryItemByIdUseCase,
    required this.refreshInventoryCatalogDataUseCase,
    required this.createInventoryItemUseCase,
    required this.updateInventoryItemUseCase,
    required this.deleteInventoryItemsUseCase,
    required this.detailInventoryItemUseCase,

    required this.getCollectionNodesUseCase,
    required this.getCollectionNodeByIdUseCase,
    required this.createCollectionNodeUseCase,
    required this.updateCollectionNodeUseCase,
    required this.deleteCollectionNodesUseCase,
    required this.moveCollectionNodeUseCase,
  });
}

/// Initializes local databases and resolves all dependencies.
Future<AppDependencies> initDependencies() async {
  final dir = await getApplicationDocumentsDirectory();
  final isar = await Isar.open([
    CatalogCompositionModelSchema,
    CatalogItemModelSchema,
    CollectionNodeModelSchema,
    InventoryItemModelSchema,
  ], directory: dir.path);

  // Core & Repositories
  final httpClient = http.Client();
  final transactionManager = IsarTransactionManager(isar);
  final catalogRepo = IsarCatalogRepository(isar);
  final inventoryRepo = IsarInventoryRepository(isar);
  final collectionRepo = IsarCollectionRepository(isar);

  final remoteDatasource = RebrickableRemoteDatasourceImpl(
    client: httpClient,
    apiKey: 'c081e855079747ee05e6084e755407d4',
  );

  // Domain Services
  final collectionAggregationService = CollectionAggregationService(
    collectionRepo,
  );
  final catalogPropagationService = CatalogPropagationService(
    inventoryRepo,
    collectionRepo,
    collectionAggregationService,
  );

  // Shared UseCases
  final syncExternalItemUseCase = SyncExternalItemUseCase(
    catalogRepo,
    remoteDatasource,
    transactionManager,
  );

  final refreshCatalogItemsUseCase = RefreshCatalogItemsUseCase(
    remoteDatasource,
    catalogRepo,
    transactionManager,
    catalogPropagationService,
  );

  return AppDependencies(
    // Catalog
    syncUseCase: syncExternalItemUseCase,
    getCatalogItemsUseCase: GetCatalogItemsUseCase(catalogRepo),
    getCatalogItemByIdUseCase: GetCatalogItemByIdUseCase(catalogRepo),
    importNewCatalogItemsUseCase: ImportNewCatalogItemsUseCase(
      remoteDatasource,
      syncExternalItemUseCase,
      catalogRepo,
    ),
    getCatalogCompositionsUseCase: GetCatalogCompositionsUseCase(catalogRepo),
    deleteCatalogItemsUseCase: DeleteCatalogItemsUseCase(
      catalogRepo,
      transactionManager,
    ),
    createCatalogItemUseCase: CreateCatalogItemUseCase(
      catalogRepo,
      transactionManager,
    ),
    updateCatalogItemUseCase: UpdateCatalogItemUseCase(
      catalogRepo,
      catalogPropagationService,
      transactionManager,
    ),
    getSearchBlueprintsUseCase: GetSearchBlueprintsUseCase(remoteDatasource),
    refreshCatalogItemsUseCase: refreshCatalogItemsUseCase,
    getExternalItemDetailsUseCase: GetExternalItemDetailsUseCase(
      remoteDatasource,
    ),

    // Inventory
    getInventoryItemsUseCase: GetInventoryItemsUseCase(inventoryRepo),
    getInventoryItemByIdUseCase: GetInventoryItemByIdUseCase(inventoryRepo),
    refreshInventoryCatalogDataUseCase: RefreshInventoryCatalogDataUseCase(
      inventoryRepo,
      catalogRepo,
      refreshCatalogItemsUseCase,
    ),
    createInventoryItemUseCase: CreateInventoryItemUseCase(
      inventoryRepo,
      collectionRepo,
      collectionAggregationService,
      transactionManager,
    ),
    updateInventoryItemUseCase: UpdateInventoryItemUseCase(
      inventoryRepo,
      transactionManager,
    ),
    deleteInventoryItemsUseCase: DeleteInventoryItemsUseCase(
      inventoryRepo,
      collectionRepo,
      collectionAggregationService,
      transactionManager,
    ),
    detailInventoryItemUseCase: DetailInventoryItemUseCase(
      inventoryRepo,
      transactionManager,
    ),

    // Collection
    getCollectionNodesUseCase: GetCollectionNodesUseCase(collectionRepo),
    getCollectionNodeByIdUseCase: GetCollectionNodeByIdUseCase(collectionRepo),
    createCollectionNodeUseCase: CreateCollectionNodeUseCase(
      collectionRepo,
      collectionAggregationService,
      transactionManager,
    ),
    updateCollectionNodeUseCase: UpdateCollectionNodeUseCase(
      collectionRepo,
      collectionAggregationService,
      transactionManager,
    ),
    deleteCollectionNodesUseCase: DeleteCollectionNodesUseCase(
      collectionRepo,
      inventoryRepo,
      collectionAggregationService,
      transactionManager,
    ),
    moveCollectionNodeUseCase: MoveCollectionNodeUseCase(
      collectionRepo,
      collectionAggregationService,
      transactionManager,
    ),
  );
}
