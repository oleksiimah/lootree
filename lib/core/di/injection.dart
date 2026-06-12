import 'package:lootree/domain/usecases/catalog/delete_catalog_items_usecase.dart';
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
import '../../../data/repositories/isar_transaction_manager.dart';
import '../../data/datasources/remote/rebrickable_remote_datasource_impl.dart';

// Domain Layer
import '../../../domain/usecases/catalog/sync_external_item_usecase.dart';
import 'package:lootree/domain/usecases/catalog/get_catalog_item_by_id_usecase.dart';
import 'package:lootree/domain/usecases/catalog/get_catalog_items_usecase.dart';
import '../../domain/usecases/catalog/import_new_catalog_items_usecase.dart';
// Added new usecase import
import '../../../domain/usecases/catalog/get_catalog_compositions_usecase.dart';

/// Container for all global dependencies required to start the app.
class AppDependencies {
  final SyncExternalItemUseCase syncUseCase;
  final GetCatalogItemsUseCase getCatalogItemsUseCase;
  final GetCatalogItemByIdUseCase getCatalogItemByIdUseCase;
  final ImportNewCatalogItemsUseCase importNewCatalogItemsUseCase;

  // Dependency for composition screen
  final GetCatalogCompositionsUseCase getCatalogCompositionsUseCase;

  // Dependency for catalog detail screen
  final DeleteCatalogItemsUseCase deleteCatalogItemsUseCase;

  const AppDependencies({
    required this.syncUseCase,
    required this.getCatalogItemsUseCase,
    required this.getCatalogItemByIdUseCase,
    required this.importNewCatalogItemsUseCase,
    required this.getCatalogCompositionsUseCase,
    required this.deleteCatalogItemsUseCase,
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

  final httpClient = http.Client();
  final transactionManager = IsarTransactionManager(isar);
  final catalogRepo = IsarCatalogRepository(isar);

  // TODO: Move API key to secure storage or .env file
  final remoteDatasource = RebrickableRemoteDatasourceImpl(
    client: httpClient,
    apiKey: 'c081e855079747ee05e6084e755407d4',
  );

  return AppDependencies(
    syncUseCase: SyncExternalItemUseCase(
      catalogRepo,
      remoteDatasource,
      transactionManager,
    ),
    getCatalogItemsUseCase: GetCatalogItemsUseCase(catalogRepo),
    getCatalogItemByIdUseCase: GetCatalogItemByIdUseCase(catalogRepo),
    importNewCatalogItemsUseCase: ImportNewCatalogItemsUseCase(
      remoteDatasource,
      SyncExternalItemUseCase(
        catalogRepo,
        remoteDatasource,
        transactionManager,
      ),
      catalogRepo,
    ),
    getCatalogCompositionsUseCase: GetCatalogCompositionsUseCase(catalogRepo),
    deleteCatalogItemsUseCase: DeleteCatalogItemsUseCase(
      catalogRepo,
      transactionManager,
    ),
  );
}
