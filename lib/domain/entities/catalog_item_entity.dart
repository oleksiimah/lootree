import 'enums.dart';
import 'catalog_composition_entity.dart';
import 'inventory_item_entity.dart';

class CatalogItemEntity {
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

  final List<CatalogCompositionEntity> consistsOf;
  final List<CatalogCompositionEntity> partOf;

  final List<InventoryItemEntity> inventoryInstances;

  const CatalogItemEntity({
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
  });
}
