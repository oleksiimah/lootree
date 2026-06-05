import 'package:isar_community/isar.dart';
import 'package:lootree/data/models/local/inventory_item_model.dart';
import '../../../domain/entities/local/enums.dart';
import 'catalog_item_model.dart';

part 'collection_node_model.g.dart';

@collection
class CollectionNodeModel {
  Id id = Isar.autoIncrement;
  String name = '';
  int targetCollectionQty = 1;
  int cachedProgress = 0;

  int? cachedNewPrice;
  int? cachedUsedPrice;
  String? cachedPhotoUrl;

  @Index()
  String? cachedItemCode;

  @Enumerated(EnumType.name)
  @Index()
  LogicalType logicalType = LogicalType.leaf;

  @Index()
  int? parentId;

  @Index()
  int? catalogId;

  @Index()
  int depthLevel = 0;

  String fullPath = '';

  DateTime createdAt = DateTime.now();
  DateTime updatedAt = DateTime.now();

  final consistsOf = IsarLinks<CollectionNodeModel>();
  @Backlink(to: 'consistsOf')
  final partOf = IsarLink<CollectionNodeModel>();
  @Backlink(to: 'collectionRef')
  final inventoryItems = IsarLinks<InventoryItemModel>();
  final catalogRef = IsarLink<CatalogItemModel>();
}
