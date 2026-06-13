import 'package:equatable/equatable.dart';

sealed class InventoryCompositionListEvent extends Equatable {
  const InventoryCompositionListEvent();

  @override
  List<Object?> get props => [];
}

class InventoryCompositionListFetched extends InventoryCompositionListEvent {
  final int parentId;

  const InventoryCompositionListFetched(this.parentId);

  @override
  List<Object?> get props => [parentId];
}

class InventoryCompositionListRefreshed extends InventoryCompositionListEvent {}

class InventoryCompositionListGhostInstantiated
    extends InventoryCompositionListEvent {
  final int catalogChildId;
  final String catalogChildName;
  final String? catalogChildCode;
  final int requiredQuantity;

  const InventoryCompositionListGhostInstantiated({
    required this.catalogChildId,
    required this.catalogChildName,
    this.catalogChildCode,
    required this.requiredQuantity,
  });

  @override
  List<Object?> get props => [
    catalogChildId,
    catalogChildName,
    catalogChildCode,
    requiredQuantity,
  ];
}

/// Triggered when the user quickly changes the quantity of an existing physical item.
class InventoryCompositionListItemQuantityUpdated
    extends InventoryCompositionListEvent {
  final int itemId;
  final int newQuantity;

  const InventoryCompositionListItemQuantityUpdated(
    this.itemId,
    this.newQuantity,
  );

  @override
  List<Object?> get props => [itemId, newQuantity];
}
