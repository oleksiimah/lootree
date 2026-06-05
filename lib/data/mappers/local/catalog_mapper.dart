import 'package:isar_community/isar.dart';
import '../../models/local/catalog_item_model.dart';
import '../../models/local/catalog_composition_model.dart';
import '../../../domain/entities/local/catalog_item.dart';
import '../../../domain/entities/local/catalog_composition.dart';

extension CatalogItemModelMapper on CatalogItemModel {
  CatalogItem toDomain({bool ignoreLinks = false}) {
    return CatalogItem(
      id: id == Isar.autoIncrement ? null : id,
      name: name,
      tags: List.unmodifiable(tags),
      itemCode: itemCode,
      sourceType: sourceType,
      apiQuery: apiQuery,
      photoUrl: photoUrl,
      newPrice: newPrice,
      usedPrice: usedPrice,
      defaultPurchasePrice: defaultPurchasePrice,
      defaultSellPrice: defaultSellPrice,
      createdAt: createdAt,
      updatedAt: updatedAt,
      isArchived: isArchived,
      uniqueInventoryCount: uniqueInventoryCount,
      totalInventoryCount: totalInventoryCount,
      uniqueCollectionCount: uniqueCollectionCount,
      totalCollectionCount: totalCollectionCount,
      uniqueChildrenCount: uniqueChildrenCount,
      totalChildrenCount: totalChildrenCount,
      totalParentCount: totalParentCount,

      consistsOf: ignoreLinks || !consistsOf.isLoaded
          ? const []
          : consistsOf
                .map(
                  (e) => CatalogComposition(
                    id: e.id == Isar.autoIncrement ? null : e.id,
                    quantity: e.quantity,
                    parent: null,
                    child: e.child.value?.toDomain(ignoreLinks: true),
                  ),
                )
                .toList(),

      partOf: ignoreLinks || !partOf.isLoaded
          ? const []
          : partOf
                .map(
                  (e) => CatalogComposition(
                    id: e.id == Isar.autoIncrement ? null : e.id,
                    quantity: e.quantity,
                    parent: e.parent.value?.toDomain(ignoreLinks: true),
                    child: null,
                  ),
                )
                .toList(),
    );
  }
}

extension CatalogItemMapper on CatalogItem {
  CatalogItemModel toIsar() {
    final item = CatalogItemModel()
      ..name = name
      ..tags = List.from(tags)
      ..itemCode = itemCode
      ..sourceType = sourceType
      ..apiQuery = apiQuery
      ..photoUrl = photoUrl
      ..newPrice = newPrice
      ..usedPrice = usedPrice
      ..defaultPurchasePrice = defaultPurchasePrice
      ..defaultSellPrice = defaultSellPrice
      ..createdAt = createdAt
      ..updatedAt = updatedAt
      ..isArchived = isArchived
      ..uniqueInventoryCount = uniqueInventoryCount
      ..totalInventoryCount = totalInventoryCount
      ..uniqueCollectionCount = uniqueCollectionCount
      ..totalCollectionCount = totalCollectionCount
      ..uniqueChildrenCount = uniqueChildrenCount
      ..totalChildrenCount = totalChildrenCount
      ..totalParentCount = totalParentCount;

    if (id != null) {
      item.id = id!;
    }

    return item;
  }
}

extension CatalogCompositionModelMapper on CatalogCompositionModel {
  CatalogComposition toDomain({bool ignoreLinks = false}) {
    return CatalogComposition(
      id: id == Isar.autoIncrement ? null : id,
      quantity: quantity,
      // Check isLoaded to prevent accessing uninitialized cache
      parent: ignoreLinks || !parent.isLoaded
          ? null
          : parent.value?.toDomain(ignoreLinks: true),
      // Check isLoaded to prevent accessing uninitialized cache
      child: ignoreLinks || !child.isLoaded
          ? null
          : child.value?.toDomain(ignoreLinks: true),
    );
  }
}

extension CatalogCompositionMapper on CatalogComposition {
  CatalogCompositionModel toIsar() {
    final composition = CatalogCompositionModel()..quantity = quantity;

    if (id != null) {
      composition.id = id!;
    }

    return composition;
  }
}
