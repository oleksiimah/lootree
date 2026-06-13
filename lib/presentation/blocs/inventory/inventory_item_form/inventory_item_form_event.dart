import 'package:equatable/equatable.dart';
import '../../../../domain/entities/enums.dart';

sealed class InventoryItemFormEvent extends Equatable {
  const InventoryItemFormEvent();

  @override
  List<Object?> get props => [];
}

class InventoryItemFormInitialized extends InventoryItemFormEvent {
  final int? inventoryId;
  final int? catalogId;
  final int? collectionId;
  final int? parentId;

  const InventoryItemFormInitialized({
    this.inventoryId,
    this.catalogId,
    this.collectionId,
    this.parentId,
  });

  @override
  List<Object?> get props => [inventoryId, catalogId, collectionId, parentId];
}

class InventoryItemFormQuantityChanged extends InventoryItemFormEvent {
  final int quantity;

  const InventoryItemFormQuantityChanged(this.quantity);

  @override
  List<Object?> get props => [quantity];
}

class InventoryItemFormStatusChanged extends InventoryItemFormEvent {
  final LifecycleStatus? status;

  const InventoryItemFormStatusChanged(this.status);

  @override
  List<Object?> get props => [status];
}

class InventoryItemFormPricesChanged extends InventoryItemFormEvent {
  final int? actualPurchasePrice;
  final int? actualSellPrice;

  const InventoryItemFormPricesChanged({
    this.actualPurchasePrice,
    this.actualSellPrice,
  });

  @override
  List<Object?> get props => [actualPurchasePrice, actualSellPrice];
}

class InventoryItemFormNotesChanged extends InventoryItemFormEvent {
  final String notes;

  const InventoryItemFormNotesChanged(this.notes);

  @override
  List<Object?> get props => [notes];
}

/// Toggles the completeness state of the inventory item.
class InventoryItemFormCompletenessChanged extends InventoryItemFormEvent {
  final bool isComplete;

  const InventoryItemFormCompletenessChanged(this.isComplete);

  @override
  List<Object?> get props => [isComplete];
}

class InventoryItemFormSubmitted extends InventoryItemFormEvent {}
