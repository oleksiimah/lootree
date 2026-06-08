import '../../../domain/entities/importable_catalog_item.dart';
import '../../models/remote/rebrickable_minifig_model.dart';

extension RebrickableMinifigMapper on RebrickableInventoryMinifigModel {
  ImportableCatalogItem toDomain() {
    return ImportableCatalogItem(
      sourceReference: 'MINIFIG/$setNum',
      name: setName,
      itemCode: setNum,
      photoUrl: setImgUrl,
      newPrice: null,
      usedPrice: null,
      consistsOfQueries: const {},
      partOfQueries: const [],
    );
  }
}
