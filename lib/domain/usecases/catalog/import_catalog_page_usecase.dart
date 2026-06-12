import '../../repositories/catalog_discovery_repository.dart';
import '../../repositories/catalog_repository.dart';
import 'sync_external_item_usecase.dart';

/// Use Case for importing a specific historical page of items from the API.
/// Allows the Presentation layer to control the batching and show progress.
class ImportCatalogPageUseCase {
  final CatalogDiscoveryRepository _remoteDatasource;
  final SyncExternalItemUseCase _syncExternalItem;
  final CatalogRepository _repository;

  const ImportCatalogPageUseCase(
    this._remoteDatasource,
    this._syncExternalItem,
    this._repository,
  );

  Future<void> call({
    required String itemType,
    required String themeId,
    required int page,
  }) async {
    final externalItems = await _remoteDatasource.discoverItems(
      itemType: itemType,
      page: page,
      limit: 50,
      filters: {'theme_id': themeId, 'ordering': '-year'},
    );

    for (final item in externalItems) {
      final existingItem = await _repository.getItemByApiQuery(
        item.sourceReference,
      );
      if (existingItem != null) continue;

      // Add delay before syncing each individual new item
      await Future.delayed(const Duration(seconds: 1));
      await _syncExternalItem(item.sourceReference);
    }
  }
}
