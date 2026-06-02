import 'package:isar_community/isar.dart';
import 'enums.dart';
import 'catalog_composition.dart';
import 'inventory_item.dart';

part 'catalog_item.g.dart';

@collection
class CatalogItem {
  Id id = Isar.autoIncrement;
  String name = '';
  List<String> tags = [];

  @Index()
  String? itemCode;

  @Enumerated(EnumType.name)
  SourceType sourceType = SourceType.manual;

  String? apiQuery;
  String? photoUrl;
  int? newPrice;
  int? usedPrice;

  int? defaultPurchasePrice;
  int? defaultSellPrice;

  @Backlink(to: 'parent')
  final consistsOf = IsarLinks<CatalogComposition>();

  @Backlink(to: 'child')
  final partOf = IsarLinks<CatalogComposition>();

  @Backlink(to: 'catalogRef')
  final IsarLinks<InventoryItem> inventoryInstances =
      IsarLinks<InventoryItem>();
}
