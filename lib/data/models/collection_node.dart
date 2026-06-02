import 'package:isar_community/isar.dart';
import '../../domain/entities/enums.dart';
import 'catalog_item.dart';

part 'collection_node.g.dart';

@collection
class CollectionNode {
  Id id = Isar.autoIncrement;
  String name = '';
  int targetCollectionQty = 1;
  int cachedProgress = 0;

  int? cachedNewPrice;
  int? cachedUsedPrice;
  String? cachedPhotoUrl;

  @Enumerated(EnumType.name)
  LogicalType logicalType = LogicalType.leaf;

  final IsarLinks<CollectionNode> consistsOf = IsarLinks<CollectionNode>();
  @Backlink(to: 'consistsOf')
  final IsarLink<CollectionNode> partOf = IsarLink<CollectionNode>();

  final IsarLink<CatalogItem> catalogRef = IsarLink<CatalogItem>();
}
