import '../../../domain/entities/importable_catalog_item.dart';
import '../../models/remote/rebrickable_part_model.dart';

extension RebrickablePartMapper on RebrickablePartModel {
  ImportableCatalogItem toDomain() {
    return ImportableCatalogItem(
      sourceReference: 'PART/$partNum',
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
