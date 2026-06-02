import 'package:isar_community/isar.dart';
import '../models/inventory_item_model.dart';
import '../../domain/entities/inventory_item.dart';
import 'catalog_mapper.dart';
import 'collection_node_mapper.dart';

extension InventoryItemModelMapper on InventoryItemModel {
  InventoryItem toDomain({bool ignoreLinks = false}) {
    return InventoryItem(
      id: id == Isar.autoIncrement ? null : id,
      isComplete: isComplete,
      quantity: quantity,
      status: status,
      actualPurchasePrice: actualPurchasePrice,
      actualSellPrice: actualSellPrice,
      conditionNotes: conditionNotes,

      consistsOf: ignoreLinks
          ? const []
          : consistsOf.map((e) => e.toDomain(ignoreLinks: true)).toList(),

      partOf: ignoreLinks ? null : partOf.value?.toDomain(ignoreLinks: true),

      catalogRef: catalogRef.value?.toDomain(ignoreLinks: true),
      collectionRef: collectionRef.value?.toDomain(ignoreLinks: true),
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
      ..conditionNotes = conditionNotes;

    if (id != null) {
      item.id = id!;
    }

    return item;
  }
}
