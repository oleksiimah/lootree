import 'enums.dart';
import 'catalog_item.dart';

class CollectionNode {
  final int? id;
  final String name;
  final int targetCollectionQty;
  final int cachedProgress;

  final int? cachedNewPrice;
  final int? cachedUsedPrice;
  final String? cachedPhotoUrl;
  final String? cachedItemCode;

  final LogicalType logicalType;

  final int? parentId;
  final int? catalogId;
  final int depthLevel;
  final String fullPath;

  final DateTime createdAt;
  final DateTime updatedAt;

  final List<CollectionNode> consistsOf;
  final CollectionNode? partOf;
  final CatalogItem? catalogRef;

  CollectionNode({
    this.id,
    required this.name,
    this.targetCollectionQty = 1,
    this.cachedProgress = 0,
    this.cachedNewPrice,
    this.cachedUsedPrice,
    this.cachedPhotoUrl,
    this.cachedItemCode,
    this.logicalType = LogicalType.leaf,
    this.parentId,
    this.catalogId,
    this.depthLevel = 0,
    this.fullPath = '',
    this.consistsOf = const [],
    this.partOf,
    this.catalogRef,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now() {
    if (targetCollectionQty < 1) {
      throw Exception('The target quantity cannot be less than 1.');
    }
    if (logicalType == LogicalType.leaf &&
        catalogId == null &&
        catalogRef == null) {
      throw Exception('The end node (leaf) must refer to a directory.');
    }
  }

  // ==========================================
  // GETTERS
  // ==========================================

  bool get isCompleted => cachedProgress >= targetCollectionQty;

  int get displayNewPrice {
    if (logicalType == LogicalType.leaf) {
      return catalogRef?.newPrice ?? 0;
    }
    return cachedNewPrice ?? 0;
  }

  int get displayUsedPrice {
    if (logicalType == LogicalType.leaf) {
      return catalogRef?.usedPrice ?? 0;
    }
    return cachedUsedPrice ?? 0;
  }

  String? get displayPhotoUrl {
    if (logicalType == LogicalType.leaf) {
      return catalogRef?.photoUrl;
    }
    return cachedPhotoUrl;
  }

  // ==========================================
  // BUSINESS METHODS
  // ==========================================

  /// Adds a child node with rule validation.
  CollectionNode addChild(CollectionNode child) {
    if (logicalType == LogicalType.leaf) {
      throw Exception(
        'It is not possible to add a child element to a leaf node.',
      );
    }

    final updatedConsistsOf = List<CollectionNode>.from(consistsOf)..add(child);

    return copyWith(consistsOf: updatedConsistsOf, updatedAt: DateTime.now());
  }

  /// Updates the progress with validation.
  CollectionNode updateProgress(int newProgress) {
    if (newProgress < 0) {
      throw Exception('Progress cannot be negative.');
    }
    return copyWith(cachedProgress: newProgress, updatedAt: DateTime.now());
  }

  /// Recalculates cached aggregate fields based on direct children.
  /// Does not interact with the database; relies on injected data.
  CollectionNode recalculateFrom(List<CollectionNode> directChildren) {
    if (logicalType == LogicalType.leaf) return this;

    int newPriceSum = 0;
    int usedPriceSum = 0;
    String? firstAvailablePhoto;

    // Apply business rules based on LogicalType
    if (logicalType == LogicalType.and) {
      for (final child in directChildren) {
        newPriceSum += child.displayNewPrice;
        usedPriceSum += child.displayUsedPrice;
        firstAvailablePhoto ??= child.displayPhotoUrl;
      }
    } else if (logicalType == LogicalType.or) {
      // Example rule: OR takes the max price and the first photo
      for (final child in directChildren) {
        if (child.displayNewPrice > newPriceSum) {
          newPriceSum = child.displayNewPrice;
        }
        if (child.displayUsedPrice > usedPriceSum) {
          usedPriceSum = child.displayUsedPrice;
        }
        firstAvailablePhoto ??= child.displayPhotoUrl;
      }
    }

    return copyWith(
      cachedNewPrice: newPriceSum,
      cachedUsedPrice: usedPriceSum,
      cachedPhotoUrl: firstAvailablePhoto,
      updatedAt: DateTime.now(),
    );
  }

  /// Standard copyWith method to ensure object immutability.
  CollectionNode copyWith({
    int? id,
    String? name,
    int? targetCollectionQty,
    int? cachedProgress,
    int? cachedNewPrice,
    int? cachedUsedPrice,
    String? cachedPhotoUrl,
    String? cachedItemCode,
    LogicalType? logicalType,
    int? parentId,
    int? catalogId,
    int? depthLevel,
    String? fullPath,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<CollectionNode>? consistsOf,
    CollectionNode? partOf,
    CatalogItem? catalogRef,
  }) {
    return CollectionNode(
      id: id ?? this.id,
      name: name ?? this.name,
      targetCollectionQty: targetCollectionQty ?? this.targetCollectionQty,
      cachedProgress: cachedProgress ?? this.cachedProgress,
      cachedNewPrice: cachedNewPrice ?? this.cachedNewPrice,
      cachedUsedPrice: cachedUsedPrice ?? this.cachedUsedPrice,
      cachedPhotoUrl: cachedPhotoUrl ?? this.cachedPhotoUrl,
      cachedItemCode: cachedItemCode ?? this.cachedItemCode,
      logicalType: logicalType ?? this.logicalType,
      parentId: parentId ?? this.parentId,
      catalogId: catalogId ?? this.catalogId,
      depthLevel: depthLevel ?? this.depthLevel,
      fullPath: fullPath ?? this.fullPath,
      consistsOf: consistsOf ?? this.consistsOf,
      partOf: partOf ?? this.partOf,
      catalogRef: catalogRef ?? this.catalogRef,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
