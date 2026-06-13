import 'package:equatable/equatable.dart';
import '../../../../domain/entities/catalog_item.dart';
import '../../../../domain/entities/inventory_item.dart';

enum InventoryCompositionListStatus { initial, loading, success, failure }

/// A wrapper to merge required blueprint data (Catalog) with physical existence (Inventory).
class InventoryCompositionRow extends Equatable {
  final CatalogItem catalogChild;
  final int requiredQuantity;

  /// If null, this item is a "ghost"
  final InventoryItem? actualItem;

  const InventoryCompositionRow({
    required this.catalogChild,
    required this.requiredQuantity,
    this.actualItem,
  });

  bool get isGhost => actualItem == null;
  int get actualQuantity => actualItem?.quantity ?? 0;

  @override
  List<Object?> get props => [catalogChild, requiredQuantity, actualItem];
}

class InventoryCompositionListState extends Equatable {
  final InventoryCompositionListStatus status;
  final int? parentId;
  final InventoryItem? parentItem;
  final List<InventoryCompositionRow> compositions;
  final String? errorMessage;

  const InventoryCompositionListState({
    this.status = InventoryCompositionListStatus.initial,
    this.parentId,
    this.parentItem,
    this.compositions = const [],
    this.errorMessage,
  });

  InventoryCompositionListState copyWith({
    InventoryCompositionListStatus? status,
    int? parentId,
    InventoryItem? parentItem,
    List<InventoryCompositionRow>? compositions,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) {
    return InventoryCompositionListState(
      status: status ?? this.status,
      parentId: parentId ?? this.parentId,
      parentItem: parentItem ?? this.parentItem,
      compositions: compositions ?? this.compositions,
      errorMessage: clearErrorMessage
          ? null
          : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
    status,
    parentId,
    parentItem,
    compositions,
    errorMessage,
  ];
}
