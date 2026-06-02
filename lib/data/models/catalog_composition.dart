import 'package:isar_community/isar.dart';
import 'catalog_item.dart';

part 'catalog_composition.g.dart';

@collection
class CatalogComposition {
  Id id = Isar.autoIncrement;

  int quantity = 1;

  final parent = IsarLink<CatalogItem>();
  final child = IsarLink<CatalogItem>();
}
