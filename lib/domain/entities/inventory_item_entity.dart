import 'enums.dart';
import 'catalog_item_entity.dart';
import 'collection_node_entity.dart';

class InventoryItemEntity {
  final int? id;
  final bool isComplete;
  final int quantity;
  final LifecycleStatus status;

  final int? actualPurchasePrice;
  final int? actualSellPrice;
  final String? conditionNotes;

  final List<InventoryItemEntity> consistsOf;

  final InventoryItemEntity? partOf;
  final CatalogItemEntity? catalogRef;
  final CollectionNodeEntity? collectionRef;

  const InventoryItemEntity({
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
