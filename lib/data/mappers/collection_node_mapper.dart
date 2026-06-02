import 'package:isar_community/isar.dart';
import '../models/collection_node.dart';
import '../../domain/entities/collection_node_entity.dart';
import 'catalog_mapper.dart';

extension CollectionNodeMapper on CollectionNode {
  CollectionNodeEntity toDomain({bool ignoreLinks = false}) {
    return CollectionNodeEntity(
      id: id == Isar.autoIncrement ? null : id,
      name: name,
      targetCollectionQty: targetCollectionQty,
      cachedProgress: cachedProgress,
      cachedNewPrice: cachedNewPrice,
      cachedUsedPrice: cachedUsedPrice,
      cachedPhotoUrl: cachedPhotoUrl,
      logicalType: logicalType,

      consistsOf: ignoreLinks
          ? const []
          : consistsOf.map((e) => e.toDomain(ignoreLinks: true)).toList(),

      partOf: ignoreLinks ? null : partOf.value?.toDomain(ignoreLinks: true),

      catalogRef: catalogRef.value?.toDomain(ignoreLinks: true),
    );
  }
}

extension CollectionNodeEntityMapper on CollectionNodeEntity {
  CollectionNode toIsar() {
    final node = CollectionNode()
      ..name = name
      ..targetCollectionQty = targetCollectionQty
      ..cachedProgress = cachedProgress
      ..cachedNewPrice = cachedNewPrice
      ..cachedUsedPrice = cachedUsedPrice
      ..cachedPhotoUrl = cachedPhotoUrl
      ..logicalType = logicalType;

    if (id != null) {
      node.id = id!;
    }

    return node;
  }
}
