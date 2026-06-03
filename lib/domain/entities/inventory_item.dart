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

  final int? catalogId;
  final int? collectionId;
  final int? parentId;
  final int childrenCount;

  final List<InventoryItem> consistsOf;
  final InventoryItem? partOf;
  final CatalogItem? catalogRef;
  final CollectionNode? collectionRef;

  final DateTime createdAt;
  final DateTime updatedAt;

  final String? catalogName;
  final String? catalogItemCode;

  InventoryItem({
    this.id,
    this.isComplete = true,
    this.quantity = 1,
    this.status = LifecycleStatus.inStock,
    this.actualPurchasePrice,
    this.actualSellPrice,
    this.conditionNotes,
    this.catalogId,
    this.collectionId,
    this.parentId,
    this.childrenCount = 0,
    this.consistsOf = const [],
    this.partOf,
    this.catalogRef,
    this.collectionRef,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.catalogName,
    this.catalogItemCode,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();
}
