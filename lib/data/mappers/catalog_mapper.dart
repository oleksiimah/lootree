import 'package:isar_community/isar.dart';
import '../models/catalog_item.dart';
import '../models/catalog_composition.dart';
import '../../domain/entities/catalog_item_entity.dart';
import '../../domain/entities/catalog_composition_entity.dart';

extension CatalogItemMapper on CatalogItem {
  CatalogItemEntity toDomain({bool ignoreLinks = false}) {
    return CatalogItemEntity(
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

      consistsOf: ignoreLinks
          ? const []
          : consistsOf.map((e) => e.toDomain(ignoreLinks: true)).toList(),

      partOf: ignoreLinks
          ? const []
          : partOf.map((e) => e.toDomain(ignoreLinks: true)).toList(),
    );
  }
}

extension CatalogItemEntityMapper on CatalogItemEntity {
  CatalogItem toIsar() {
    final item = CatalogItem()
      ..name = name
      ..tags = List.from(tags)
      ..itemCode = itemCode
      ..sourceType = sourceType
      ..apiQuery = apiQuery
      ..photoUrl = photoUrl
      ..newPrice = newPrice
      ..usedPrice = usedPrice
      ..defaultPurchasePrice = defaultPurchasePrice
      ..defaultSellPrice = defaultSellPrice;

    if (id != null) {
      item.id = id!;
    }

    return item;
  }
}

extension CatalogCompositionMapper on CatalogComposition {
  CatalogCompositionEntity toDomain({bool ignoreLinks = false}) {
    return CatalogCompositionEntity(
      id: id == Isar.autoIncrement ? null : id,
      quantity: quantity,
      parent: ignoreLinks ? null : parent.value?.toDomain(),
      child: ignoreLinks ? null : child.value?.toDomain(),
    );
  }
}

extension CatalogCompositionEntityMapper on CatalogCompositionEntity {
  CatalogComposition toIsar() {
    final composition = CatalogComposition()..quantity = quantity;

    if (id != null) {
      composition.id = id!;
    }

    return composition;
  }
}
