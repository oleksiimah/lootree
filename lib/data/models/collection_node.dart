import 'package:isar_community/isar.dart';
import 'enums.dart';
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

  int get displayNewPrice {
    if (logicalType == LogicalType.leaf) {
      return catalogRef.value?.newPrice ?? 0;
    }
    return cachedNewPrice ?? 0;
  }

  int get displayUsedPrice {
    if (logicalType == LogicalType.leaf) {
      return catalogRef.value?.usedPrice ?? 0;
    }
    return cachedUsedPrice ?? 0;
  }

  String? get displayPhotoUrl {
    if (logicalType == LogicalType.leaf) {
      return catalogRef.value?.photoUrl;
    }
    return cachedPhotoUrl;
  }
}
