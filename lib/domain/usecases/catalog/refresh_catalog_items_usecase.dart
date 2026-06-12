import '../../entities/catalog_item.dart';
import '../../repositories/catalog_discovery_repository.dart';
import '../../repositories/catalog_repository.dart';
import '../../repositories/transaction_manager.dart';
import '../../services/catalog_propagation_service.dart';

/// Use Case for refreshing local catalog items with fresh API data.
/// Internally orchestrates the cascading updates to Collection and Inventory.
class RefreshCatalogItemsUseCase {
  final CatalogDiscoveryRepository _remoteDatasource;
  final CatalogRepository _repository;
  final TransactionManager _transactionManager;
  final CatalogPropagationService _propagationService;

  const RefreshCatalogItemsUseCase(
    this._remoteDatasource,
    this._repository,
    this._transactionManager,
    this._propagationService,
  );

  Future<void> call(List<CatalogItem> itemsToRefresh) async {
    if (itemsToRefresh.isEmpty) return;

    final apiLinkedItems = itemsToRefresh
        .where((item) => item.apiQuery != null && item.apiQuery!.isNotEmpty)
        .toList();

    if (apiLinkedItems.isEmpty) return;

    // Fetch API data concurrently without locking the local database
    final apiQueries = apiLinkedItems.map((item) => item.apiQuery!).toList();
    final remoteItems = await _remoteDatasource.syncItemsBulk(apiQueries);

    if (remoteItems.isEmpty) return;

    final remoteItemsMap = {
      for (var item in remoteItems) item.sourceReference: item,
    };

    final updatedItems = <CatalogItem>[];

    for (final localItem in apiLinkedItems) {
      final remoteData = remoteItemsMap[localItem.apiQuery];

      if (remoteData != null) {
        updatedItems.add(
          localItem.copyWith(
            name: remoteData.name,
            photoUrl: remoteData.photoUrl ?? localItem.photoUrl,
            newPrice: remoteData.newPrice ?? localItem.newPrice,
            usedPrice: remoteData.usedPrice ?? localItem.usedPrice,
            updatedAt: DateTime.now(),
          ),
        );
      }
    }

    if (updatedItems.isEmpty) return;

    await _transactionManager.execute(() async {
      // Update catalog
      await _repository.updateItemsBulk(updatedItems);

      // Delegate cascading to Domain Service
      await _propagationService.propagate(updatedItems);
    });
  }
}
