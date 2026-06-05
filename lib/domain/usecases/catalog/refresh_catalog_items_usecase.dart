import '../../datasources/remote_catalog_datasource.dart';
import '../../entities/local/catalog_item.dart';
import '../../repositories/catalog_repository.dart';
import '../../repositories/transaction_manager.dart';

/// Use Case for refreshing a specific list of local catalog items with fresh API data.
/// Handles 1 or multiple items concurrently. Skips custom local items without an API link.
class RefreshCatalogItemsUseCase {
  final RemoteCatalogDatasource _remoteDatasource;
  final CatalogRepository _repository;
  final TransactionManager _transactionManager;

  const RefreshCatalogItemsUseCase(
    this._remoteDatasource,
    this._repository,
    this._transactionManager,
  );

  Future<void> call(List<CatalogItem> itemsToRefresh) async {
    if (itemsToRefresh.isEmpty) return;

    // Filter out custom local items that don't have an external API link
    final apiLinkedItems = itemsToRefresh
        .where((item) => item.apiQuery != null && item.apiQuery!.isNotEmpty)
        .toList();

    if (apiLinkedItems.isEmpty) return;

    final updatedItems = <CatalogItem>[];

    // Optimize network requests by executing them concurrently (max 10 at a time)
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
      await _repository.updateItemsBulk(updatedItems);
    });
  }

  /// Helper to split large lists into smaller chunks for parallel network processing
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
