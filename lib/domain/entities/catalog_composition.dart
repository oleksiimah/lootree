import 'catalog_item.dart';

class CatalogComposition {
  final int? id;
  final int quantity;

  final CatalogItem? parent;
  final CatalogItem? child;

  const CatalogComposition({
    this.id,
    this.quantity = 1,
    this.parent,
    this.child,
  });
}
