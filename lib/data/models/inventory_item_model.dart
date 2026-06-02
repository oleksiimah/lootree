import 'package:isar_community/isar.dart';
import '../../domain/entities/enums.dart';
import 'catalog_item_model.dart';
import 'collection_node_model.dart';

part 'inventory_item_model.g.dart';

@collection
class InventoryItemModel {
  Id id = Isar.autoIncrement;
  bool isComplete = true;
  int quantity = 1;

  @Enumerated(EnumType.name)
  LifecycleStatus status = LifecycleStatus.inStock;

  int? actualPurchasePrice;
  int? actualSellPrice;
  String? conditionNotes;

  final consistsOf = IsarLinks<InventoryItemModel>();
  @Backlink(to: 'consistsOf')
  final partOf = IsarLink<InventoryItemModel>();

  final catalogRef = IsarLink<CatalogItemModel>();
  final collectionRef = IsarLink<CollectionNodeModel>();
}
