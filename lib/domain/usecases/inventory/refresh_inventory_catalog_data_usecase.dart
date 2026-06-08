import '../../entities/catalog_item.dart';
import '../../entities/inventory_item.dart';
import '../../repositories/catalog_repository.dart';
import '../../repositories/inventory_repository.dart';
import '../catalog/refresh_catalog_items_usecase.dart';

/// Use Case for refreshing external catalog data for a specific subset of inventory items.
///
/// Triggered by a "pull-to-refresh" action on the Inventory screen.
/// It recursively gathers all physical items within the current context,
/// extracts their underlying Catalog definitions, and delegates the actual
/// API fetching and cascading updates to [RefreshCatalogItemsUseCase].
class RefreshInventoryCatalogDataUseCase {
  final InventoryRepository _inventoryRepository;
  final CatalogRepository _catalogRepository;
  final RefreshCatalogItemsUseCase _refreshCatalogUseCase;

  static const int _chunkSize = 500;

  const RefreshInventoryCatalogDataUseCase(
    this._inventoryRepository,
    this._catalogRepository,
    this._refreshCatalogUseCase,
  );

  Future<void> call({int? parentId, int? collectionId}) async {
    final itemsInScope = <InventoryItem>[];

    // Gather all relevant inventory items based on current UI context
    if (parentId != null) {
      // User is viewing inside a specific physical container
      final parent = await _inventoryRepository.getItemById(parentId);
      if (parent != null) {
        itemsInScope.add(parent);
        await _collectNestedChildren(parentId, itemsInScope);
      }
    } else if (collectionId != null) {
      // User is viewing physical items filtered by a collection node
      await _collectItemsByCollection(collectionId, itemsInScope);
    } else {
      // User is at the root inventory level
      await _collectRootItems(itemsInScope);
    }

    if (itemsInScope.isEmpty) return;

    // Extract strictly unique catalog IDs
    final uniqueCatalogIds = itemsInScope
        .map((item) => item.catalogId)
        .whereType<int>() // removes nulls
        .toSet();

    if (uniqueCatalogIds.isEmpty) return;

    // Fetch the actual Catalog Items required for the refresh
    final catalogItemsToRefresh = <CatalogItem>[];

    for (final catId in uniqueCatalogIds) {
      final catItem = await _catalogRepository.getItemById(catId);
      // We only want to refresh items that actually came from an external API
      if (catItem != null &&
          catItem.apiQuery != null &&
          catItem.apiQuery!.isNotEmpty) {
        catalogItemsToRefresh.add(catItem);
      }
    }

    if (catalogItemsToRefresh.isEmpty) return;

    // Delegate to the heavy-lifter Use Case.
    await _refreshCatalogUseCase(catalogItemsToRefresh);
  }

  // ==========================================
  // HELPER METHODS
  // ==========================================

  Future<void> _collectNestedChildren(
    int parentId,
    List<InventoryItem> itemsToUpdate,
  ) async {
    int offset = 0;
    bool hasMore = true;

    while (hasMore) {
      final children = await _inventoryRepository.getInventoryItems(
        offset: offset,
        limit: _chunkSize,
        filter: InventoryFilter(parentId: parentId),
      );

      if (children.isEmpty) break;

      for (final child in children) {
        if (!itemsToUpdate.any((i) => i.id == child.id)) {
          itemsToUpdate.add(child);
          if (child.id != null) {
            await _collectNestedChildren(child.id!, itemsToUpdate);
          }
        }
      }

      if (children.length < _chunkSize) {
        hasMore = false;
      } else {
        offset += _chunkSize;
      }
    }
  }

  Future<void> _collectItemsByCollection(
    int collectionId,
    List<InventoryItem> itemsToUpdate,
  ) async {
    int offset = 0;
    bool hasMore = true;

    while (hasMore) {
      final chunk = await _inventoryRepository.getInventoryItems(
        offset: offset,
        limit: _chunkSize,
        filter: InventoryFilter(collectionId: collectionId),
      );

      if (chunk.isEmpty) break;
      itemsToUpdate.addAll(chunk);

      if (chunk.length < _chunkSize) {
        hasMore = false;
      } else {
        offset += _chunkSize;
      }
    }
  }

  Future<void> _collectRootItems(List<InventoryItem> itemsToUpdate) async {
    int offset = 0;
    bool hasMore = true;

    while (hasMore) {
      final chunk = await _inventoryRepository.getInventoryItems(
        offset: offset,
        limit: _chunkSize,
        filter: InventoryFilter(isRootNode: true),
      );

      if (chunk.isEmpty) break;
      itemsToUpdate.addAll(chunk);

      if (chunk.length < _chunkSize) {
        hasMore = false;
      } else {
        offset += _chunkSize;
      }
    }
  }
}
