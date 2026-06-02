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

  const CatalogItem({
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
