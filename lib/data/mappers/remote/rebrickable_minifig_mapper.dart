import '../../../domain/entities/remote/external_catalog_item.dart';
import '../../models/remote/rebrickable_minifig_model.dart';

extension RebrickableMinifigMapper on RebrickableInventoryMinifigModel {
  ExternalCatalogItem toDomain() {
    return ExternalCatalogItem(
      apiQuery: 'MINIFIG/$setNum',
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
