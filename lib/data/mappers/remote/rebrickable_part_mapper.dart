import '../../../domain/entities/remote/external_catalog_item.dart';
import '../../models/remote/rebrickable_part_model.dart';

extension RebrickablePartMapper on RebrickablePartModel {
  ExternalCatalogItem toDomain() {
    return ExternalCatalogItem(
      apiQuery: 'PART/$partNum',
      name: partName,
      itemCode: partNum,
      photoUrl: partImgUrl,
      newPrice: null,
      usedPrice: null,
      consistsOfQueries: const {},
      partOfQueries: const [],
    );
  }
}
