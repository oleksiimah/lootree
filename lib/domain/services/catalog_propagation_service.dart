import '../entities/catalog_item.dart';
import '../repositories/collection_repository.dart';
import '../repositories/inventory_repository.dart';
import 'collection_aggregation_service.dart';

/// Domain Service responsible for propagating flat field updates from
/// Catalog Items down to denormalized Inventory and Collection entities.
///
/// This is an internal mechanism invoked by Use Cases that mutate Catalog Items
/// (e.g., UpdateCatalogItemUseCase, RefreshCatalogItemsUseCase).
class CatalogPropagationService {
  final InventoryRepository _inventoryRepository;
  final CollectionRepository _collectionRepository;
  final CollectionAggregationService _aggregationService;

  const CatalogPropagationService(
    this._inventoryRepository,
    this._collectionRepository,
    this._aggregationService,
  );

  /// Must be called INSIDE the transaction of the invoking Use Case
  /// to ensure atomicity of the entire operation.
  Future<void> propagate(List<CatalogItem> updatedItems) async {
    if (updatedItems.isEmpty) return;

    final parentNodesToRecalculate = <int>{};

    for (final item in updatedItems) {
      // Update flat Inventory Items via pagination chunking
      await _updateInventoryChunks(item);

      // Update Collection Leaf Nodes via pagination chunking
      await _updateCollectionLeafChunks(item, parentNodesToRecalculate);
    }

    // Delegate Tree Recalculation to the Collection Domain Service
    for (final parentId in parentNodesToRecalculate) {
      await _aggregationService.recalculateForNode(parentId);
    }
  }

  Future<void> _updateInventoryChunks(CatalogItem item) async {
    int offset = 0;
    const int limit = 500;
    bool hasMore = true;

    while (hasMore) {
      final inventoryItems = await _inventoryRepository.getInventoryItems(
        offset: offset,
        limit: limit,
        filter: InventoryFilter(catalogId: item.id),
      );

      if (inventoryItems.isEmpty) {
        hasMore = false;
      } else {
        final updatedInventory = inventoryItems
            .map(
              (inv) => inv.copyWith(
                catalogName: item.name,
                catalogItemCode: item.itemCode,
                updatedAt: DateTime.now(),
              ),
            )
            .toList();

        await _inventoryRepository.updateItemsBulk(updatedInventory);
        offset += limit;
      }
    }
  }

  Future<void> _updateCollectionLeafChunks(
    CatalogItem item,
    Set<int> parentNodesToRecalculate,
  ) async {
    int offset = 0;
    const int limit = 500;
    bool hasMore = true;

    while (hasMore) {
      final collectionNodes = await _collectionRepository.getCollectionNodes(
        offset: offset,
        limit: limit,
        filter: CollectionFilter(catalogId: item.id),
      );

      if (collectionNodes.isEmpty) {
        hasMore = false;
      } else {
        final updatedNodes = collectionNodes.map((node) {
          if (node.parentId != null) {
            parentNodesToRecalculate.add(node.parentId!);
          }
          return node.copyWith(
            cachedNewPrice: item.newPrice,
            cachedUsedPrice: item.usedPrice,
            cachedPhotoUrl: item.photoUrl,
            cachedItemCode: item.itemCode,
            updatedAt: DateTime.now(),
          );
        }).toList();

        await _collectionRepository.updateNodesBulk(updatedNodes);
        offset += limit;
      }
    }
  }
}
