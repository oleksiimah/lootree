import 'package:isar_community/isar.dart';
import '../models/collection_node_model.dart';
import '../../domain/entities/collection_node.dart';
import 'catalog_mapper.dart';

extension CollectionNodeModelMapper on CollectionNodeModel {
  CollectionNode toDomain({bool ignoreLinks = false}) {
    return CollectionNode(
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

extension CollectionNodeMapper on CollectionNode {
  CollectionNodeModel toIsar() {
    final node = CollectionNodeModel()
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
