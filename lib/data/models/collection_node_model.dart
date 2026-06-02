import 'package:isar_community/isar.dart';
import '../../domain/entities/enums.dart';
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

  @Enumerated(EnumType.name)
  LogicalType logicalType = LogicalType.leaf;

  final IsarLinks<CollectionNodeModel> consistsOf =
      IsarLinks<CollectionNodeModel>();
  @Backlink(to: 'consistsOf')
  final IsarLink<CollectionNodeModel> partOf = IsarLink<CollectionNodeModel>();

  final IsarLink<CatalogItemModel> catalogRef = IsarLink<CatalogItemModel>();
}
