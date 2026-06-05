import 'package:isar_community/isar.dart';
import 'package:lootree/data/models/local/collection_node_model.dart';
import '../../../domain/entities/local/enums.dart';
import 'catalog_composition_model.dart';
import 'inventory_item_model.dart';

part 'catalog_item_model.g.dart';

@collection
class CatalogItemModel {
  Id id = Isar.autoIncrement;
  String name = '';
  List<String> tags = [];

  @Index()
  String? itemCode;

  @Enumerated(EnumType.name)
  SourceType sourceType = SourceType.manual;

  @Index()
  String? apiQuery;
  String? photoUrl;
  int? newPrice;
  int? usedPrice;

  int? defaultPurchasePrice;
  int? defaultSellPrice;

  DateTime createdAt = DateTime.now();
  DateTime updatedAt = DateTime.now();
  bool isArchived = false;

  int uniqueInventoryCount = 0;
  int totalInventoryCount = 0;
  int uniqueCollectionCount = 0;
  int totalCollectionCount = 0;
  int uniqueChildrenCount = 0;
  int totalChildrenCount = 0;
  int totalParentCount = 0;

  @Backlink(to: 'parent')
  final consistsOf = IsarLinks<CatalogCompositionModel>();
  @Backlink(to: 'child')
  final partOf = IsarLinks<CatalogCompositionModel>();
  @Backlink(to: 'catalogRef')
  final collectionNodes = IsarLinks<CollectionNodeModel>();
  @Backlink(to: 'catalogRef')
  final inventoryInstances = IsarLinks<InventoryItemModel>();
}
