import '../../../domain/entities/importable_catalog_item.dart';
import '../../models/remote/rebrickable_set_model.dart';

extension RebrickableSetMapper on RebrickableSetModel {
  ImportableCatalogItem toDomain() {
    return ImportableCatalogItem(
      sourceReference: 'SET/$setNum', // Unified format: TYPE/ID
      name: name,
      itemCode: setNum,
      photoUrl: setImgUrl,
      newPrice: null, // Rebrickable provides no pricing data
      usedPrice: null,
      // Relationships (consistsOf/partOf) are empty here.
      // They will be populated by the Remote Datasource implementation
      // making additional API calls to /minifigs/ and /parts/ endpoints.
      consistsOfQueries: const {},
      partOfQueries: const [],
    );
  }
}
