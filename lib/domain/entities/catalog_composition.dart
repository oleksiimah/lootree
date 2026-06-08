import 'catalog_item.dart';

class CatalogComposition {
  final int? id;
  final int quantity;

  final CatalogItem? parent;
  final CatalogItem? child;

  CatalogComposition({this.id, this.quantity = 1, this.parent, this.child}) {
    if (quantity < 1) {
      throw Exception('Quantity cannot be less than 1.');
    }
  }

  // ==========================================
  // BUSINESS METHODS
  // ==========================================

  /// Updates the quantity of the composition
  CatalogComposition updateQuantity(int newQuantity) {
    if (newQuantity < 1) {
      throw Exception('Quantity cannot be less than 1.');
    }
    return copyWith(quantity: newQuantity);
  }

  /// Standard copyWith method to ensure object immutability
  CatalogComposition copyWith({
    int? id,
    int? quantity,
    CatalogItem? parent,
    CatalogItem? child,
  }) {
    return CatalogComposition(
      id: id ?? this.id,
      quantity: quantity ?? this.quantity,
      parent: parent ?? this.parent,
      child: child ?? this.child,
    );
  }
}
