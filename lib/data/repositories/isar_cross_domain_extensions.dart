import 'package:isar_community/isar.dart';
import 'package:lootree/domain/entities/enums.dart';
import 'package:lootree/data/models/local/collection_node_model.dart';
import 'package:lootree/data/models/local/inventory_item_model.dart';

extension IsarCrossDomainOperations on Isar {
  /// Method WITHOUT writeTxn. Should be called ONLY inside an existing transaction.
  Future<void> recalculateCollectionTreeProgressAtomic(
    int startingNodeId,
  ) async {
    int? currentId = startingNodeId;

    while (currentId != null) {
      final node = await collectionNodeModels.get(currentId);
      if (node == null) break;

      if (node.logicalType == LogicalType.leaf) {
        final inventoryItems = await inventoryItemModels
            .filter()
            .collectionIdEqualTo(currentId)
            .findAll();

        final totalQty = inventoryItems.fold<int>(
          0,
          (sum, item) => sum + item.quantity,
        );
        node.cachedProgress = totalQty;
      } else {
        final children = await collectionNodeModels
            .filter()
            .parentIdEqualTo(currentId)
            .findAll();

        final totalChildrenProgress = children.fold<int>(
          0,
          (sum, child) => sum + child.cachedProgress,
        );
        node.cachedProgress = totalChildrenProgress;
      }

      await collectionNodeModels.put(node);
      currentId = node.parentId;
    }
  }

  /// Method WITHOUT writeTxn. Should be called ONLY inside an existing transaction.
  Future<void> clearInventoryCollectionLinksAtomic(
    List<int> deletedCollectionIds,
  ) async {
    final linkedInventory = await inventoryItemModels
        .filter()
        .anyOf(deletedCollectionIds, (q, id) => q.collectionIdEqualTo(id))
        .findAll();

    for (final inv in linkedInventory) {
      inv.collectionId = null;
      inv.collectionRef.value = null;
    }
    await inventoryItemModels.putAll(linkedInventory);
    for (final inv in linkedInventory) {
      await inv.collectionRef.save();
    }
  }
}
