import '../../repositories/catalog_discovery_repository.dart';
import '../../repositories/catalog_repository.dart';
import 'sync_external_item_usecase.dart';

/// Use Case for importing the most recently added items from the external API.
/// Scans pages until it finds a completely fully-imported page to prevent gaps.
class ImportNewCatalogItemsUseCase {
  final CatalogDiscoveryRepository _remoteDatasource;
  final SyncExternalItemUseCase _syncExternalItem;
  final CatalogRepository _repository;

  const ImportNewCatalogItemsUseCase(
    this._remoteDatasource,
    this._syncExternalItem,
    this._repository,
  );

  Future<void> call({required String itemType, required String themeId}) async {
    int page = 1;
    bool keepScanning = true;

    while (keepScanning) {
      final externalItems = await _remoteDatasource.discoverItems(
        itemType: itemType,
        page: page,
        limit: 50,
        filters: {'theme_id': themeId, 'ordering': '-year'},
      );

      if (externalItems.isEmpty) break;

      int existingItemsCount = 0;

      for (final item in externalItems) {
        final existingItem = await _repository.getItemByApiQuery(
          item.sourceReference,
        );

        if (existingItem != null) {
          existingItemsCount++;
          continue;
        }

        // Add delay before executing the deep import
        await Future.delayed(const Duration(seconds: 1));

        // Deep import for the new item
        await _syncExternalItem(item.sourceReference);
      }

      // If all 50 items on this page are already in the database,
      // we've reached the historical data we already imported. Stop.
      if (existingItemsCount == externalItems.length) {
        keepScanning = false;
      } else {
        page++;
        // Delay before fetching the next page of discovery results
        await Future.delayed(const Duration(seconds: 1));
      }
    }
  }
}
