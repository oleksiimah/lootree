import 'enums.dart';
import 'catalog_item.dart';
import 'collection_node.dart';

class InventoryItem {
  final int? id;
  final bool isComplete;
  final int quantity;

  final LifecycleStatus? status;

  final int? actualPurchasePrice;
  final int? actualSellPrice;
  final String? conditionNotes;

  final int? catalogId;
  final int? collectionId;
  final int? parentId;
  final int childrenCount;

  final List<InventoryItem> consistsOf;
  final InventoryItem? partOf;
  final CatalogItem? catalogRef;
  final CollectionNode? collectionRef;

  final DateTime createdAt;
  final DateTime updatedAt;

  final String? catalogName;
  final String? catalogItemCode;

  InventoryItem({
    this.id,
    this.isComplete = true,
    this.quantity = 1,
    this.status,
    this.actualPurchasePrice,
    this.actualSellPrice,
    this.conditionNotes,
    this.catalogId,
    this.collectionId,
    this.parentId,
    this.childrenCount = 0,
    this.consistsOf = const [],
    this.partOf,
    this.catalogRef,
    this.collectionRef,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.catalogName,
    this.catalogItemCode,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now() {
    if (quantity < 1) {
      throw Exception('Quantity cannot be less than 1.');
    }
  }

  // ==========================================
  // GETTERS
  // ==========================================

  bool get canChangeStatus {
    final hasDefinedChild = consistsOf.any((child) => child.status != null);
    final hasDefinedParent = partOf?.status != null;

    return !hasDefinedChild && !hasDefinedParent;
  }

  // ==========================================
  // BUSINESS METHODS
  // ==========================================

  /// Changes the status of the item if allowed by business rules
  InventoryItem changeStatus(LifecycleStatus? newStatus) {
    if (!canChangeStatus) {
      throw Exception(
        'Cannot change status: child or parent item has a defined status.',
      );
    }
    return copyWith(status: newStatus, updatedAt: DateTime.now());
  }

  /// Toggles the completion state. Actual logic of diffing belongs to a Domain Service/UseCase.
  InventoryItem markAsComplete(bool complete) {
    return copyWith(isComplete: complete, updatedAt: DateTime.now());
  }

  /// Standard copyWith method to ensure object immutability
  InventoryItem copyWith({
    int? id,
    bool? isComplete,
    int? quantity,
    LifecycleStatus? status,
    bool setStatusToNull = false,
    int? actualPurchasePrice,
    int? actualSellPrice,
    String? conditionNotes,
    int? catalogId,
    int? collectionId,
    int? parentId,
    int? childrenCount,
    List<InventoryItem>? consistsOf,
    InventoryItem? partOf,
    CatalogItem? catalogRef,
    CollectionNode? collectionRef,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? catalogName,
    String? catalogItemCode,
  }) {
    return InventoryItem(
      id: id ?? this.id,
      isComplete: isComplete ?? this.isComplete,
      quantity: quantity ?? this.quantity,
      status: setStatusToNull ? null : (status ?? this.status),
      actualPurchasePrice: actualPurchasePrice ?? this.actualPurchasePrice,
      actualSellPrice: actualSellPrice ?? this.actualSellPrice,
      conditionNotes: conditionNotes ?? this.conditionNotes,
      catalogId: catalogId ?? this.catalogId,
      collectionId: collectionId ?? this.collectionId,
      parentId: parentId ?? this.parentId,
      childrenCount: childrenCount ?? this.childrenCount,
      consistsOf: consistsOf ?? this.consistsOf,
      partOf: partOf ?? this.partOf,
      catalogRef: catalogRef ?? this.catalogRef,
      collectionRef: collectionRef ?? this.collectionRef,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      catalogName: catalogName ?? this.catalogName,
      catalogItemCode: catalogItemCode ?? this.catalogItemCode,
    );
  }
}
