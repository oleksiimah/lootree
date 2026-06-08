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

    final updatedItems = <CatalogItem>[];

    // Fetch API data concurrently without locking the local database
    for (var chunk in _chunkList(apiLinkedItems, 10)) {
      final futures = chunk.map((localItem) async {
        final remoteData = await _remoteDatasource.getItemDetails(
          localItem.apiQuery!,
        );

        if (remoteData != null) {
          return localItem.copyWith(
            name: remoteData.name,
            photoUrl: remoteData.photoUrl ?? localItem.photoUrl,
            newPrice: remoteData.newPrice ?? localItem.newPrice,
            usedPrice: remoteData.usedPrice ?? localItem.usedPrice,
            updatedAt: DateTime.now(),
          );
        }
        return null;
      });

      final results = await Future.wait(futures);
      updatedItems.addAll(results.whereType<CatalogItem>());
    }

    if (updatedItems.isEmpty) return;

    await _transactionManager.execute(() async {
      // Update catalog
      await _repository.updateItemsBulk(updatedItems);

      // Delegate cascading to Domain Service
      await _propagationService.propagate(updatedItems);
    });
  }

  // Helper to split large lists
  List<List<T>> _chunkList<T>(List<T> list, int chunkSize) {
    var chunks = <List<T>>[];
    for (var i = 0; i < list.length; i += chunkSize) {
      chunks.add(
        list.sublist(
          i,
          i + chunkSize > list.length ? list.length : i + chunkSize,
        ),
      );
    }
    return chunks;
  }
}
