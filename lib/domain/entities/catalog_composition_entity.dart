import 'catalog_item_entity.dart';

class CatalogCompositionEntity {
  final int? id;
  final int quantity;

  final CatalogItemEntity? parent;
  final CatalogItemEntity? child;

  const CatalogCompositionEntity({
    this.id,
    this.quantity = 1,
    this.parent,
    this.child,
  });
}
