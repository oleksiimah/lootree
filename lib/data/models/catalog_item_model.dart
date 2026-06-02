import 'package:isar_community/isar.dart';
import '../../domain/entities/enums.dart';
import 'catalog_composition_model.dart';
import 'inventory_item_model.dart';

part 'catalog_item_model.g.dart';

@collection
class CatalogItemModel {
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
  final consistsOf = IsarLinks<CatalogCompositionModel>();

  @Backlink(to: 'child')
  final partOf = IsarLinks<CatalogCompositionModel>();

  @Backlink(to: 'catalogRef')
  final inventoryInstances = IsarLinks<InventoryItemModel>();
}
