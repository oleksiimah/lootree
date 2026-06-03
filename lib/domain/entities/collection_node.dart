import 'enums.dart';
import 'catalog_item.dart';

class CollectionNode {
  final int? id;
  final String name;
  final int targetCollectionQty;
  final int cachedProgress;

  final int? cachedNewPrice;
  final int? cachedUsedPrice;
  final String? cachedPhotoUrl;
  final String? cachedItemCode;

  final LogicalType logicalType;

  final int? parentId;
  final int? catalogId;
  final int depthLevel;
  final String fullPath;

  final DateTime createdAt;
  final DateTime updatedAt;

  final List<CollectionNode> consistsOf;
  final CollectionNode? partOf;
  final CatalogItem? catalogRef;

  CollectionNode({
    this.id,
    required this.name,
    this.targetCollectionQty = 1,
    this.cachedProgress = 0,
    this.cachedNewPrice,
    this.cachedUsedPrice,
    this.cachedPhotoUrl,
    this.cachedItemCode,
    this.logicalType = LogicalType.leaf,
    this.parentId,
    this.catalogId,
    this.depthLevel = 0,
    this.fullPath = '',
    this.consistsOf = const [],
    this.partOf,
    this.catalogRef,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  int get displayNewPrice {
    if (logicalType == LogicalType.leaf) {
      return catalogRef?.newPrice ?? 0;
    }
    return cachedNewPrice ?? 0;
  }

  int get displayUsedPrice {
    if (logicalType == LogicalType.leaf) {
      return catalogRef?.usedPrice ?? 0;
    }
    return cachedUsedPrice ?? 0;
  }

  String? get displayPhotoUrl {
    if (logicalType == LogicalType.leaf) {
      return catalogRef?.photoUrl;
    }
    return cachedPhotoUrl;
  }
}
