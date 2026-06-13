import 'package:equatable/equatable.dart';
import '../../../../domain/entities/catalog_item.dart';
import '../../../../domain/entities/inventory_item.dart';

enum InventoryItemDetailStatus { initial, loading, success, failure }

/// A wrapper to merge required blueprint data (Catalog) with physical existence (Inventory).
class InventoryCompositionRow extends Equatable {
  final CatalogItem catalogChild;
  final int requiredQuantity;

  /// If null, this item is a "ghost" (it belongs to the set, but isn't explicitly detailed)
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

class InventoryItemDetailState extends Equatable {
  final InventoryItemDetailStatus status;

  final InventoryItem? item;

  // The catalog blueprint of the current item (used to render the header)
  final CatalogItem? catalogItem;

  // The merged list of what this item should contain vs what it actually contains
  final List<InventoryCompositionRow> consistsOfPreview;
  // What items this current item is physically inside of
  final List<InventoryItem> partOfPreview;

  final String? errorMessage;
  final bool popScreen;

  const InventoryItemDetailState({
    this.status = InventoryItemDetailStatus.initial,
    this.item,
    this.catalogItem,
    this.consistsOfPreview = const [],
    this.partOfPreview = const [],
    this.errorMessage,
    this.popScreen = false,
  });

  InventoryItemDetailState copyWith({
    InventoryItemDetailStatus? status,
    InventoryItem? item,
    CatalogItem? catalogItem,
    List<InventoryCompositionRow>? consistsOfPreview,
    List<InventoryItem>? partOfPreview,
    String? errorMessage,
    bool clearErrorMessage = false,
    bool? popScreen,
  }) {
    return InventoryItemDetailState(
      status: status ?? this.status,
      item: item ?? this.item,
      catalogItem: catalogItem ?? this.catalogItem,
      consistsOfPreview: consistsOfPreview ?? this.consistsOfPreview,
      partOfPreview: partOfPreview ?? this.partOfPreview,
      errorMessage: clearErrorMessage
          ? null
          : (errorMessage ?? this.errorMessage),
      popScreen: popScreen ?? this.popScreen,
    );
  }

  @override
  List<Object?> get props => [
    status,
    item,
    catalogItem,
    consistsOfPreview,
    partOfPreview,
    errorMessage,
    popScreen,
  ];
}
