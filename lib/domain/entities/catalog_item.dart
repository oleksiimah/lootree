import 'package:lootree/domain/entities/collection_node.dart';

import 'enums.dart';
import 'catalog_composition.dart';
import 'inventory_item.dart';

class CatalogItem {
  final int? id;
  final String name;
  final List<String> tags;
  final String? itemCode;
  final SourceType sourceType;
  final String? apiQuery;
  final String? photoUrl;
  final int? newPrice;
  final int? usedPrice;
  final int? defaultPurchasePrice;
  final int? defaultSellPrice;

  final List<CatalogComposition> consistsOf;
  final List<CatalogComposition> partOf;
  final List<InventoryItem> inventoryInstances;
  final List<CollectionNode> collectionNodes;

  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isArchived;

  final int uniqueInventoryCount;
  final int totalInventoryCount;
  final int uniqueCollectionCount;
  final int totalCollectionCount;
  final int uniqueChildrenCount;
  final int totalChildrenCount;
  final int totalParentCount;

  CatalogItem({
    this.id,
    required this.name,
    this.tags = const [],
    this.itemCode,
    this.sourceType = SourceType.manual,
    this.apiQuery,
    this.photoUrl,
    this.newPrice,
    this.usedPrice,
    this.defaultPurchasePrice,
    this.defaultSellPrice,
    this.consistsOf = const [],
    this.partOf = const [],
    this.inventoryInstances = const [],
    this.collectionNodes = const [],
    DateTime? createdAt,
    DateTime? updatedAt,
    this.isArchived = false,
    this.uniqueInventoryCount = 0,
    this.totalInventoryCount = 0,
    this.uniqueCollectionCount = 0,
    this.totalCollectionCount = 0,
    this.uniqueChildrenCount = 0,
    this.totalChildrenCount = 0,
    this.totalParentCount = 0,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();
}
