import 'package:equatable/equatable.dart';
import '../../../../domain/entities/catalog_item.dart';
import '../../../../domain/entities/enums.dart';
import '../../../../domain/entities/inventory_item.dart';

enum InventoryItemFormStatus { initial, loading, success, failure }

class InventoryItemFormState extends Equatable {
  final InventoryItemFormStatus status;

  // Core Entities
  final InventoryItem? initialItem;
  final CatalogItem? catalogItem;

  // Context IDs for creation
  final int? catalogId;
  final int? collectionId;
  final int? parentId;

  // Editable Form Fields
  final int quantity;
  final LifecycleStatus? lifecycleStatus;
  final int? actualPurchasePrice;
  final int? actualSellPrice;
  final String conditionNotes;
  final bool isComplete;

  final String? errorMessage;

  const InventoryItemFormState({
    this.status = InventoryItemFormStatus.initial,
    this.initialItem,
    this.catalogItem,
    this.catalogId,
    this.collectionId,
    this.parentId,
    this.quantity = 1,
    this.lifecycleStatus,
    this.actualPurchasePrice,
    this.actualSellPrice,
    this.conditionNotes = '',
    this.isComplete = true,
    this.errorMessage,
  });

  bool get isEditing => initialItem != null;

  InventoryItemFormState copyWith({
    InventoryItemFormStatus? status,
    InventoryItem? initialItem,
    CatalogItem? catalogItem,
    int? catalogId,
    int? collectionId,
    int? parentId,
    int? quantity,
    LifecycleStatus? lifecycleStatus,
    bool clearStatus = false,
    int? actualPurchasePrice,
    int? actualSellPrice,
    String? conditionNotes,
    bool? isComplete,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) {
    return InventoryItemFormState(
      status: status ?? this.status,
      initialItem: initialItem ?? this.initialItem,
      catalogItem: catalogItem ?? this.catalogItem,
      catalogId: catalogId ?? this.catalogId,
      collectionId: collectionId ?? this.collectionId,
      parentId: parentId ?? this.parentId,
      quantity: quantity ?? this.quantity,
      lifecycleStatus: clearStatus
          ? null
          : (lifecycleStatus ?? this.lifecycleStatus),
      actualPurchasePrice: actualPurchasePrice ?? this.actualPurchasePrice,
      actualSellPrice: actualSellPrice ?? this.actualSellPrice,
      conditionNotes: conditionNotes ?? this.conditionNotes,
      isComplete: isComplete ?? this.isComplete,
      errorMessage: clearErrorMessage
          ? null
          : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
    status,
    initialItem,
    catalogItem,
    catalogId,
    collectionId,
    parentId,
    quantity,
    lifecycleStatus,
    actualPurchasePrice,
    actualSellPrice,
    conditionNotes,
    isComplete,
    errorMessage,
  ];
}
