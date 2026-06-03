import 'package:isar_community/isar.dart';
import 'catalog_item_model.dart';

part 'catalog_composition_model.g.dart';

@collection
class CatalogCompositionModel {
  Id id = Isar.autoIncrement;

  int quantity = 1;

  @Index()
  int parentId = -1;

  @Index()
  int childId = -1;

  final parent = IsarLink<CatalogItemModel>();
  final child = IsarLink<CatalogItemModel>();
}
