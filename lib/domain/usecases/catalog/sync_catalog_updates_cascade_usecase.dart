import '../../entities/catalog_item.dart';
import '../../entities/collection_node.dart';
import '../../entities/enums.dart';
import '../../repositories/collection_repository.dart';
import '../../repositories/inventory_repository.dart';
import '../../repositories/transaction_manager.dart';

/// Use Case for cascading catalog updates to dependent entities.
/// Updates flat cached fields in Inventory and recursively recalculates
/// denormalized prices and photos up the Collection tree hierarchy.
class SyncCatalogUpdatesCascadeUseCase {
  final InventoryRepository _inventoryRepository;
  final CollectionRepository _collectionRepository;
  final TransactionManager _transactionManager;

  const SyncCatalogUpdatesCascadeUseCase(
    this._inventoryRepository,
    this._collectionRepository,
    this._transactionManager,
  );

  Future<void> call(List<CatalogItem> updatedItems) async {
    if (updatedItems.isEmpty) return;

    await _transactionManager.execute(() async {
      final parentNodesToRecalculate = <int>{};

      for (final item in updatedItems) {
        // Update flat Inventory Items via pagination chunking
        await _updateInventoryChunks(item);

        // Update Collection Leaf Nodes via pagination chunking
        await _updateCollectionLeafChunks(item, parentNodesToRecalculate);
      }

      // Recalculate Collection Tree upwards
      await _recalculateTreeUpwards(parentNodesToRecalculate);
    });
  }

  // Processes inventory updates in chunks to prevent memory overload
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

  // Processes collection leaf updates in chunks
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

  /// Recursively recalculates parent nodes up to the tree root.
  Future<void> _recalculateTreeUpwards(Set<int> currentLevelParentIds) async {
    if (currentLevelParentIds.isEmpty) return;

    final nextLevelParentIds = <int>{};
    final nodesToUpdate = <CollectionNode>[];

    for (final parentId in currentLevelParentIds) {
      final parentNode = await _collectionRepository.getNodeById(parentId);
      if (parentNode == null) continue;

      // Note: We assume a single node won't have 500+ immediate children,
      // but if it does, chunking should be applied here too.
      final children = await _collectionRepository.getCollectionNodes(
        offset: 0,
        limit: 500,
        filter: CollectionFilter(
          currentRootId: parentId,
          minRelativeDepth: 1,
          maxRelativeDepth: 1,
        ),
      );

      if (children.isEmpty) continue;

      int newPriceSum = 0;
      int usedPriceSum = 0;
      int validNewPrices = 0;
      int validUsedPrices = 0;
      String? firstPhotoUrl;

      for (final child in children) {
        if (child.displayNewPrice > 0) {
          newPriceSum += child.displayNewPrice;
          validNewPrices++;
        }
        if (child.displayUsedPrice > 0) {
          usedPriceSum += child.displayUsedPrice;
          validUsedPrices++;
        }
        firstPhotoUrl ??= child.displayPhotoUrl;
      }

      int calculatedNewPrice = 0;
      int calculatedUsedPrice = 0;

      if (parentNode.logicalType == LogicalType.and) {
        calculatedNewPrice = newPriceSum;
        calculatedUsedPrice = usedPriceSum;
      } else if (parentNode.logicalType == LogicalType.or) {
        calculatedNewPrice = validNewPrices > 0
            ? (newPriceSum / validNewPrices).round()
            : 0;
        calculatedUsedPrice = validUsedPrices > 0
            ? (usedPriceSum / validUsedPrices).round()
            : 0;
      }

      final updatedParent = parentNode.copyWith(
        cachedNewPrice: calculatedNewPrice,
        cachedUsedPrice: calculatedUsedPrice,
        cachedPhotoUrl: firstPhotoUrl,
        updatedAt: DateTime.now(),
      );

      nodesToUpdate.add(updatedParent);

      if (updatedParent.parentId != null) {
        nextLevelParentIds.add(updatedParent.parentId!);
      }
    }

    if (nodesToUpdate.isNotEmpty) {
      await _collectionRepository.updateNodesBulk(nodesToUpdate);
      await _recalculateTreeUpwards(nextLevelParentIds);
    }
  }
}
