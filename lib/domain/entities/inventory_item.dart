import 'enums.dart';
import 'catalog_item.dart';
import 'collection_node.dart';

class InventoryItem {
  final int? id;
  final bool isComplete;
  final int quantity;
  final LifecycleStatus status;

  final int? actualPurchasePrice;
  final int? actualSellPrice;
  final String? conditionNotes;

  final List<InventoryItem> consistsOf;

  final InventoryItem? partOf;
  final CatalogItem? catalogRef;
  final CollectionNode? collectionRef;

  const InventoryItem({
    this.id,
    this.isComplete = true,
    this.quantity = 1,
    this.status = LifecycleStatus.inStock,
    this.actualPurchasePrice,
    this.actualSellPrice,
    this.conditionNotes,
    this.consistsOf = const [],
    this.partOf,
    this.catalogRef,
    this.collectionRef,
  });
}
