import 'package:isar_community/isar.dart';
import '../../models/local/inventory_item_model.dart';
import '../../../domain/entities/local/inventory_item.dart';
import '../../../domain/entities/local/catalog_item.dart';
import '../../../domain/entities/local/collection_node.dart';
import 'catalog_mapper.dart';
import 'collection_mapper.dart';

extension InventoryItemModelMapper on InventoryItemModel {
  InventoryItem toDomain({
    bool ignoreLinks = false,
    CatalogItem? preloadedCatalog,
    CollectionNode? preloadedCollection,
    InventoryItem? preloadedPartOf,
    List<InventoryItem>? preloadedConsistsOf,
  }) {
    return InventoryItem(
      id: id == Isar.autoIncrement ? null : id,
      isComplete: isComplete,
      quantity: quantity,
      status: status,
      actualPurchasePrice: actualPurchasePrice,
      actualSellPrice: actualSellPrice,
      conditionNotes: conditionNotes,

      catalogId: catalogId,
      collectionId: collectionId,
      parentId: parentId,
      childrenCount: childrenCount,

      createdAt: createdAt,
      updatedAt: updatedAt,

      catalogName: catalogName,
      catalogItemCode: catalogItemCode,

      consistsOf:
          preloadedConsistsOf ??
          (ignoreLinks
              ? const []
              : consistsOf.map((e) => e.toDomain(ignoreLinks: true)).toList()),

      partOf:
          preloadedPartOf ??
          (ignoreLinks ? null : partOf.value?.toDomain(ignoreLinks: true)),

      catalogRef:
          preloadedCatalog ??
          (ignoreLinks ? null : catalogRef.value?.toDomain(ignoreLinks: true)),

      collectionRef:
          preloadedCollection ??
          (ignoreLinks
              ? null
              : collectionRef.value?.toDomain(ignoreLinks: true)),
    );
  }
}

extension InventoryItemMapper on InventoryItem {
  InventoryItemModel toIsar() {
    final item = InventoryItemModel()
      ..isComplete = isComplete
      ..quantity = quantity
      ..status = status
      ..actualPurchasePrice = actualPurchasePrice
      ..actualSellPrice = actualSellPrice
      ..conditionNotes = conditionNotes
      ..catalogId = catalogId
      ..collectionId = collectionId
      ..parentId = parentId
      ..childrenCount = childrenCount
      ..createdAt = createdAt
      ..updatedAt = updatedAt
      ..catalogName = catalogName
      ..catalogItemCode = catalogItemCode;

    if (id != null) {
      item.id = id!;
    }

    return item;
  }
}
