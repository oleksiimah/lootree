import 'package:equatable/equatable.dart';

sealed class InventoryItemDetailEvent extends Equatable {
  const InventoryItemDetailEvent();

  @override
  List<Object?> get props => [];
}

class InventoryItemDetailFetched extends InventoryItemDetailEvent {
  final int itemId;

  const InventoryItemDetailFetched(this.itemId);

  @override
  List<Object?> get props => [itemId];
}

class InventoryItemDetailRefreshed extends InventoryItemDetailEvent {}

class InventoryItemDetailDeleted extends InventoryItemDetailEvent {}

/// Triggered when the user clicks "+" on a ghost item to instantiate it physically.
class InventoryItemDetailGhostInstantiated extends InventoryItemDetailEvent {
  final int catalogChildId;
  final String catalogChildName;
  final String? catalogChildCode;
  final int requiredQuantity;

  const InventoryItemDetailGhostInstantiated({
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
