import 'package:isar_community/isar.dart';
import '../../domain/entities/enums.dart';
import 'catalog_item.dart';
import 'collection_node.dart';

part 'inventory_item.g.dart';

@collection
class InventoryItem {
  Id id = Isar.autoIncrement;
  bool isComplete = true;
  int quantity = 1;

  @Enumerated(EnumType.name)
  LifecycleStatus status = LifecycleStatus.inStock;

  int? actualPurchasePrice;
  int? actualSellPrice;
  String? conditionNotes;

  final IsarLinks<InventoryItem> consistsOf = IsarLinks<InventoryItem>();
  @Backlink(to: 'consistsOf')
  final IsarLink<InventoryItem> partOf = IsarLink<InventoryItem>();

  final IsarLink<CatalogItem> catalogRef = IsarLink<CatalogItem>();
  final IsarLink<CollectionNode> collectionRef = IsarLink<CollectionNode>();
}
