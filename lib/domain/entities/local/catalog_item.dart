import 'package:lootree/domain/entities/local/collection_node.dart';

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
       updatedAt = updatedAt ?? DateTime.now() {
    if (name.trim().isEmpty) {
      throw Exception('Catalog item name cannot be empty.');
    }
    if ((newPrice != null && newPrice! < 0) ||
        (usedPrice != null && usedPrice! < 0) ||
        (defaultPurchasePrice != null && defaultPurchasePrice! < 0) ||
        (defaultSellPrice != null && defaultSellPrice! < 0)) {
      throw Exception('Prices cannot be negative.');
    }
  }

  // ==========================================
  // BUSINESS METHODS
  // ==========================================

  /// Archives the catalog item
  CatalogItem archive() {
    return copyWith(isArchived: true, updatedAt: DateTime.now());
  }

  /// Restores the catalog item from archive
  CatalogItem unarchive() {
    return copyWith(isArchived: false, updatedAt: DateTime.now());
  }

  /// Standard copyWith method to ensure object immutability
  CatalogItem copyWith({
    int? id,
    String? name,
    List<String>? tags,
    String? itemCode,
    SourceType? sourceType,
    String? apiQuery,
    String? photoUrl,
    int? newPrice,
    int? usedPrice,
    int? defaultPurchasePrice,
    int? defaultSellPrice,
    List<CatalogComposition>? consistsOf,
    List<CatalogComposition>? partOf,
    List<InventoryItem>? inventoryInstances,
    List<CollectionNode>? collectionNodes,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isArchived,
    int? uniqueInventoryCount,
    int? totalInventoryCount,
    int? uniqueCollectionCount,
    int? totalCollectionCount,
    int? uniqueChildrenCount,
    int? totalChildrenCount,
    int? totalParentCount,
  }) {
    return CatalogItem(
      id: id ?? this.id,
      name: name ?? this.name,
      tags: tags ?? this.tags,
      itemCode: itemCode ?? this.itemCode,
      sourceType: sourceType ?? this.sourceType,
      apiQuery: apiQuery ?? this.apiQuery,
      photoUrl: photoUrl ?? this.photoUrl,
      newPrice: newPrice ?? this.newPrice,
      usedPrice: usedPrice ?? this.usedPrice,
      defaultPurchasePrice: defaultPurchasePrice ?? this.defaultPurchasePrice,
      defaultSellPrice: defaultSellPrice ?? this.defaultSellPrice,
      consistsOf: consistsOf ?? this.consistsOf,
      partOf: partOf ?? this.partOf,
      inventoryInstances: inventoryInstances ?? this.inventoryInstances,
      collectionNodes: collectionNodes ?? this.collectionNodes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isArchived: isArchived ?? this.isArchived,
      uniqueInventoryCount: uniqueInventoryCount ?? this.uniqueInventoryCount,
      totalInventoryCount: totalInventoryCount ?? this.totalInventoryCount,
      uniqueCollectionCount:
          uniqueCollectionCount ?? this.uniqueCollectionCount,
      totalCollectionCount: totalCollectionCount ?? this.totalCollectionCount,
      uniqueChildrenCount: uniqueChildrenCount ?? this.uniqueChildrenCount,
      totalChildrenCount: totalChildrenCount ?? this.totalChildrenCount,
      totalParentCount: totalParentCount ?? this.totalParentCount,
    );
  }
}
