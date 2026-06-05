import 'package:isar_community/isar.dart';
import '../../models/local/collection_node_model.dart';
import '../../../domain/entities/local/collection_node.dart';
import '../../../domain/entities/local/catalog_item.dart';
import 'catalog_mapper.dart';

extension CollectionNodeModelMapper on CollectionNodeModel {
  CollectionNode toDomain({
    bool ignoreLinks = false,
    CatalogItem? preloadedCatalog,
  }) {
    return CollectionNode(
      id: id == Isar.autoIncrement ? null : id,
      name: name,
      targetCollectionQty: targetCollectionQty,
      cachedProgress: cachedProgress,
      cachedNewPrice: cachedNewPrice,
      cachedUsedPrice: cachedUsedPrice,
      cachedPhotoUrl: cachedPhotoUrl,
      cachedItemCode: cachedItemCode,
      logicalType: logicalType,
      parentId: parentId,
      catalogId: catalogId,
      depthLevel: depthLevel,
      fullPath: fullPath,
      createdAt: createdAt,
      updatedAt: updatedAt,

      consistsOf: ignoreLinks
          ? const []
          : consistsOf.map((e) => e.toDomain(ignoreLinks: true)).toList(),

      partOf: ignoreLinks ? null : partOf.value?.toDomain(ignoreLinks: true),

      catalogRef:
          preloadedCatalog ??
          (ignoreLinks ? null : catalogRef.value?.toDomain(ignoreLinks: true)),
    );
  }
}

extension CollectionNodeMapper on CollectionNode {
  CollectionNodeModel toIsar() {
    final node = CollectionNodeModel()
      ..name = name
      ..targetCollectionQty = targetCollectionQty
      ..cachedProgress = cachedProgress
      ..cachedNewPrice = cachedNewPrice
      ..cachedUsedPrice = cachedUsedPrice
      ..cachedPhotoUrl = cachedPhotoUrl
      ..cachedItemCode = cachedItemCode
      ..logicalType = logicalType
      ..parentId = parentId
      ..catalogId = catalogId
      ..depthLevel = depthLevel
      ..fullPath = fullPath
      ..createdAt = createdAt
      ..updatedAt = updatedAt;

    if (id != null) {
      node.id = id!;
    }

    return node;
  }
}
