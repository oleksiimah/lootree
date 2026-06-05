// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_item_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetInventoryItemModelCollection on Isar {
  IsarCollection<InventoryItemModel> get inventoryItemModels =>
      this.collection();
}

const InventoryItemModelSchema = CollectionSchema(
  name: r'InventoryItemModel',
  id: -6721402038235694607,
  properties: {
    r'actualPurchasePrice': PropertySchema(
      id: 0,
      name: r'actualPurchasePrice',
      type: IsarType.long,
    ),
    r'actualSellPrice': PropertySchema(
      id: 1,
      name: r'actualSellPrice',
      type: IsarType.long,
    ),
    r'catalogId': PropertySchema(
      id: 2,
      name: r'catalogId',
      type: IsarType.long,
    ),
    r'catalogItemCode': PropertySchema(
      id: 3,
      name: r'catalogItemCode',
      type: IsarType.string,
    ),
    r'catalogName': PropertySchema(
      id: 4,
      name: r'catalogName',
      type: IsarType.string,
    ),
    r'childrenCount': PropertySchema(
      id: 5,
      name: r'childrenCount',
      type: IsarType.long,
    ),
    r'collectionId': PropertySchema(
      id: 6,
      name: r'collectionId',
      type: IsarType.long,
    ),
    r'conditionNotes': PropertySchema(
      id: 7,
      name: r'conditionNotes',
      type: IsarType.string,
    ),
    r'createdAt': PropertySchema(
      id: 8,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'isComplete': PropertySchema(
      id: 9,
      name: r'isComplete',
      type: IsarType.bool,
    ),
    r'parentId': PropertySchema(id: 10, name: r'parentId', type: IsarType.long),
    r'quantity': PropertySchema(id: 11, name: r'quantity', type: IsarType.long),
    r'status': PropertySchema(
      id: 12,
      name: r'status',
      type: IsarType.string,
      enumMap: _InventoryItemModelstatusEnumValueMap,
    ),
    r'updatedAt': PropertySchema(
      id: 13,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
  },

  estimateSize: _inventoryItemModelEstimateSize,
  serialize: _inventoryItemModelSerialize,
  deserialize: _inventoryItemModelDeserialize,
  deserializeProp: _inventoryItemModelDeserializeProp,
  idName: r'id',
  indexes: {
    r'status': IndexSchema(
      id: -107785170620420283,
      name: r'status',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'status',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'catalogId': IndexSchema(
      id: 4783826579792418641,
      name: r'catalogId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'catalogId',
          type: IndexType.value,
          caseSensitive: false,
        ),
      ],
    ),
    r'collectionId': IndexSchema(
      id: -7489395134515229581,
      name: r'collectionId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'collectionId',
          type: IndexType.value,
          caseSensitive: false,
        ),
      ],
    ),
    r'parentId': IndexSchema(
      id: -809199838039056779,
      name: r'parentId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'parentId',
          type: IndexType.value,
          caseSensitive: false,
        ),
      ],
    ),
    r'catalogName': IndexSchema(
      id: -6080489991267989496,
      name: r'catalogName',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'catalogName',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'catalogItemCode': IndexSchema(
      id: 935150842045719229,
      name: r'catalogItemCode',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'catalogItemCode',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {
    r'consistsOf': LinkSchema(
      id: -7216383182256842340,
      name: r'consistsOf',
      target: r'InventoryItemModel',
      single: false,
    ),
    r'partOf': LinkSchema(
      id: 8924723620469065306,
      name: r'partOf',
      target: r'InventoryItemModel',
      single: true,
      linkName: r'consistsOf',
    ),
    r'catalogRef': LinkSchema(
      id: -5915131380858637704,
      name: r'catalogRef',
      target: r'CatalogItemModel',
      single: true,
    ),
    r'collectionRef': LinkSchema(
      id: -3604724428657616047,
      name: r'collectionRef',
      target: r'CollectionNodeModel',
      single: true,
    ),
  },
  embeddedSchemas: {},

  getId: _inventoryItemModelGetId,
  getLinks: _inventoryItemModelGetLinks,
  attach: _inventoryItemModelAttach,
  version: '3.3.2',
);

int _inventoryItemModelEstimateSize(
  InventoryItemModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.catalogItemCode;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.catalogName;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.conditionNotes;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.status;
    if (value != null) {
      bytesCount += 3 + value.name.length * 3;
    }
  }
  return bytesCount;
}

void _inventoryItemModelSerialize(
  InventoryItemModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.actualPurchasePrice);
  writer.writeLong(offsets[1], object.actualSellPrice);
  writer.writeLong(offsets[2], object.catalogId);
  writer.writeString(offsets[3], object.catalogItemCode);
  writer.writeString(offsets[4], object.catalogName);
  writer.writeLong(offsets[5], object.childrenCount);
  writer.writeLong(offsets[6], object.collectionId);
  writer.writeString(offsets[7], object.conditionNotes);
  writer.writeDateTime(offsets[8], object.createdAt);
  writer.writeBool(offsets[9], object.isComplete);
  writer.writeLong(offsets[10], object.parentId);
  writer.writeLong(offsets[11], object.quantity);
  writer.writeString(offsets[12], object.status?.name);
  writer.writeDateTime(offsets[13], object.updatedAt);
}

InventoryItemModel _inventoryItemModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = InventoryItemModel();
  object.actualPurchasePrice = reader.readLongOrNull(offsets[0]);
  object.actualSellPrice = reader.readLongOrNull(offsets[1]);
  object.catalogId = reader.readLongOrNull(offsets[2]);
  object.catalogItemCode = reader.readStringOrNull(offsets[3]);
  object.catalogName = reader.readStringOrNull(offsets[4]);
  object.childrenCount = reader.readLong(offsets[5]);
  object.collectionId = reader.readLongOrNull(offsets[6]);
  object.conditionNotes = reader.readStringOrNull(offsets[7]);
  object.createdAt = reader.readDateTime(offsets[8]);
  object.id = id;
  object.isComplete = reader.readBool(offsets[9]);
  object.parentId = reader.readLongOrNull(offsets[10]);
  object.quantity = reader.readLong(offsets[11]);
  object.status =
      _InventoryItemModelstatusValueEnumMap[reader.readStringOrNull(
        offsets[12],
      )];
  object.updatedAt = reader.readDateTime(offsets[13]);
  return object;
}

P _inventoryItemModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLongOrNull(offset)) as P;
    case 1:
      return (reader.readLongOrNull(offset)) as P;
    case 2:
      return (reader.readLongOrNull(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
    case 6:
      return (reader.readLongOrNull(offset)) as P;
    case 7:
      return (reader.readStringOrNull(offset)) as P;
    case 8:
      return (reader.readDateTime(offset)) as P;
    case 9:
      return (reader.readBool(offset)) as P;
    case 10:
      return (reader.readLongOrNull(offset)) as P;
    case 11:
      return (reader.readLong(offset)) as P;
    case 12:
      return (_InventoryItemModelstatusValueEnumMap[reader.readStringOrNull(
            offset,
          )])
          as P;
    case 13:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _InventoryItemModelstatusEnumValueMap = {
  r'inTransit': r'inTransit',
  r'inStock': r'inStock',
  r'forSale': r'forSale',
  r'reserved': r'reserved',
  r'sold': r'sold',
};
const _InventoryItemModelstatusValueEnumMap = {
  r'inTransit': LifecycleStatus.inTransit,
  r'inStock': LifecycleStatus.inStock,
  r'forSale': LifecycleStatus.forSale,
  r'reserved': LifecycleStatus.reserved,
  r'sold': LifecycleStatus.sold,
};

Id _inventoryItemModelGetId(InventoryItemModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _inventoryItemModelGetLinks(
  InventoryItemModel object,
) {
  return [
    object.consistsOf,
    object.partOf,
    object.catalogRef,
    object.collectionRef,
  ];
}

void _inventoryItemModelAttach(
  IsarCollection<dynamic> col,
  Id id,
  InventoryItemModel object,
) {
  object.id = id;
  object.consistsOf.attach(
    col,
    col.isar.collection<InventoryItemModel>(),
    r'consistsOf',
    id,
  );
  object.partOf.attach(
    col,
    col.isar.collection<InventoryItemModel>(),
    r'partOf',
    id,
  );
  object.catalogRef.attach(
    col,
    col.isar.collection<CatalogItemModel>(),
    r'catalogRef',
    id,
  );
  object.collectionRef.attach(
    col,
    col.isar.collection<CollectionNodeModel>(),
    r'collectionRef',
    id,
  );
}

extension InventoryItemModelQueryWhereSort
    on QueryBuilder<InventoryItemModel, InventoryItemModel, QWhere> {
  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhere>
  anyCatalogId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'catalogId'),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhere>
  anyCollectionId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'collectionId'),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhere>
  anyParentId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'parentId'),
      );
    });
  }
}

extension InventoryItemModelQueryWhere
    on QueryBuilder<InventoryItemModel, InventoryItemModel, QWhereClause> {
  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  statusIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'status', value: [null]),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  statusIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'status',
          lower: [null],
          includeLower: false,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  statusEqualTo(LifecycleStatus? status) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'status', value: [status]),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  statusNotEqualTo(LifecycleStatus? status) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'status',
                lower: [],
                upper: [status],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'status',
                lower: [status],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'status',
                lower: [status],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'status',
                lower: [],
                upper: [status],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  catalogIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'catalogId', value: [null]),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  catalogIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'catalogId',
          lower: [null],
          includeLower: false,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  catalogIdEqualTo(int? catalogId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'catalogId', value: [catalogId]),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  catalogIdNotEqualTo(int? catalogId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'catalogId',
                lower: [],
                upper: [catalogId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'catalogId',
                lower: [catalogId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'catalogId',
                lower: [catalogId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'catalogId',
                lower: [],
                upper: [catalogId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  catalogIdGreaterThan(int? catalogId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'catalogId',
          lower: [catalogId],
          includeLower: include,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  catalogIdLessThan(int? catalogId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'catalogId',
          lower: [],
          upper: [catalogId],
          includeUpper: include,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  catalogIdBetween(
    int? lowerCatalogId,
    int? upperCatalogId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'catalogId',
          lower: [lowerCatalogId],
          includeLower: includeLower,
          upper: [upperCatalogId],
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  collectionIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'collectionId', value: [null]),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  collectionIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'collectionId',
          lower: [null],
          includeLower: false,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  collectionIdEqualTo(int? collectionId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(
          indexName: r'collectionId',
          value: [collectionId],
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  collectionIdNotEqualTo(int? collectionId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'collectionId',
                lower: [],
                upper: [collectionId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'collectionId',
                lower: [collectionId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'collectionId',
                lower: [collectionId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'collectionId',
                lower: [],
                upper: [collectionId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  collectionIdGreaterThan(int? collectionId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'collectionId',
          lower: [collectionId],
          includeLower: include,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  collectionIdLessThan(int? collectionId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'collectionId',
          lower: [],
          upper: [collectionId],
          includeUpper: include,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  collectionIdBetween(
    int? lowerCollectionId,
    int? upperCollectionId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'collectionId',
          lower: [lowerCollectionId],
          includeLower: includeLower,
          upper: [upperCollectionId],
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  parentIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'parentId', value: [null]),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  parentIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'parentId',
          lower: [null],
          includeLower: false,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  parentIdEqualTo(int? parentId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'parentId', value: [parentId]),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  parentIdNotEqualTo(int? parentId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'parentId',
                lower: [],
                upper: [parentId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'parentId',
                lower: [parentId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'parentId',
                lower: [parentId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'parentId',
                lower: [],
                upper: [parentId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  parentIdGreaterThan(int? parentId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'parentId',
          lower: [parentId],
          includeLower: include,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  parentIdLessThan(int? parentId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'parentId',
          lower: [],
          upper: [parentId],
          includeUpper: include,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  parentIdBetween(
    int? lowerParentId,
    int? upperParentId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'parentId',
          lower: [lowerParentId],
          includeLower: includeLower,
          upper: [upperParentId],
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  catalogNameIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'catalogName', value: [null]),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  catalogNameIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'catalogName',
          lower: [null],
          includeLower: false,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  catalogNameEqualTo(String? catalogName) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(
          indexName: r'catalogName',
          value: [catalogName],
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  catalogNameNotEqualTo(String? catalogName) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'catalogName',
                lower: [],
                upper: [catalogName],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'catalogName',
                lower: [catalogName],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'catalogName',
                lower: [catalogName],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'catalogName',
                lower: [],
                upper: [catalogName],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  catalogItemCodeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'catalogItemCode', value: [null]),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  catalogItemCodeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'catalogItemCode',
          lower: [null],
          includeLower: false,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  catalogItemCodeEqualTo(String? catalogItemCode) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(
          indexName: r'catalogItemCode',
          value: [catalogItemCode],
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterWhereClause>
  catalogItemCodeNotEqualTo(String? catalogItemCode) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'catalogItemCode',
                lower: [],
                upper: [catalogItemCode],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'catalogItemCode',
                lower: [catalogItemCode],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'catalogItemCode',
                lower: [catalogItemCode],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'catalogItemCode',
                lower: [],
                upper: [catalogItemCode],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension InventoryItemModelQueryFilter
    on QueryBuilder<InventoryItemModel, InventoryItemModel, QFilterCondition> {
  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  actualPurchasePriceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'actualPurchasePrice'),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  actualPurchasePriceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'actualPurchasePrice'),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  actualPurchasePriceEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'actualPurchasePrice', value: value),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  actualPurchasePriceGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'actualPurchasePrice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  actualPurchasePriceLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'actualPurchasePrice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  actualPurchasePriceBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'actualPurchasePrice',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  actualSellPriceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'actualSellPrice'),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  actualSellPriceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'actualSellPrice'),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  actualSellPriceEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'actualSellPrice', value: value),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  actualSellPriceGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'actualSellPrice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  actualSellPriceLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'actualSellPrice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  actualSellPriceBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'actualSellPrice',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'catalogId'),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'catalogId'),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogIdEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'catalogId', value: value),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogIdGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'catalogId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogIdLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'catalogId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogIdBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'catalogId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogItemCodeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'catalogItemCode'),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogItemCodeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'catalogItemCode'),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogItemCodeEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'catalogItemCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogItemCodeGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'catalogItemCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogItemCodeLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'catalogItemCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogItemCodeBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'catalogItemCode',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogItemCodeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'catalogItemCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogItemCodeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'catalogItemCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogItemCodeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'catalogItemCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogItemCodeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'catalogItemCode',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogItemCodeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'catalogItemCode', value: ''),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogItemCodeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'catalogItemCode', value: ''),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogNameIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'catalogName'),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogNameIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'catalogName'),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogNameEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'catalogName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogNameGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'catalogName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogNameLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'catalogName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogNameBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'catalogName',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogNameStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'catalogName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogNameEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'catalogName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'catalogName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'catalogName',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'catalogName', value: ''),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'catalogName', value: ''),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  childrenCountEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'childrenCount', value: value),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  childrenCountGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'childrenCount',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  childrenCountLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'childrenCount',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  childrenCountBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'childrenCount',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  collectionIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'collectionId'),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  collectionIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'collectionId'),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  collectionIdEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'collectionId', value: value),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  collectionIdGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'collectionId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  collectionIdLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'collectionId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  collectionIdBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'collectionId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  conditionNotesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'conditionNotes'),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  conditionNotesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'conditionNotes'),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  conditionNotesEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'conditionNotes',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  conditionNotesGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'conditionNotes',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  conditionNotesLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'conditionNotes',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  conditionNotesBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'conditionNotes',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  conditionNotesStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'conditionNotes',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  conditionNotesEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'conditionNotes',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  conditionNotesContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'conditionNotes',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  conditionNotesMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'conditionNotes',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  conditionNotesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'conditionNotes', value: ''),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  conditionNotesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'conditionNotes', value: ''),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'createdAt', value: value),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  createdAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  createdAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'createdAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  idGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  idLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  isCompleteEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isComplete', value: value),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  parentIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'parentId'),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  parentIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'parentId'),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  parentIdEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'parentId', value: value),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  parentIdGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'parentId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  parentIdLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'parentId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  parentIdBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'parentId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  quantityEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'quantity', value: value),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  quantityGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'quantity',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  quantityLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'quantity',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  quantityBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'quantity',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  statusIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'status'),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  statusIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'status'),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  statusEqualTo(LifecycleStatus? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'status',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  statusGreaterThan(
    LifecycleStatus? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'status',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  statusLessThan(
    LifecycleStatus? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'status',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  statusBetween(
    LifecycleStatus? lower,
    LifecycleStatus? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'status',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  statusStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'status',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  statusEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'status',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  statusContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'status',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  statusMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'status',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  statusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'status', value: ''),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  statusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'status', value: ''),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  updatedAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  updatedAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  updatedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'updatedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension InventoryItemModelQueryObject
    on QueryBuilder<InventoryItemModel, InventoryItemModel, QFilterCondition> {}

extension InventoryItemModelQueryLinks
    on QueryBuilder<InventoryItemModel, InventoryItemModel, QFilterCondition> {
  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  consistsOf(FilterQuery<InventoryItemModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'consistsOf');
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  consistsOfLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', length, true, length, true);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  consistsOfIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', 0, true, 0, true);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  consistsOfIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', 0, false, 999999, true);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  consistsOfLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', 0, true, length, include);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  consistsOfLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', length, include, 999999, true);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  consistsOfLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(
        r'consistsOf',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  partOf(FilterQuery<InventoryItemModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'partOf');
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  partOfIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'partOf', 0, true, 0, true);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogRef(FilterQuery<CatalogItemModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'catalogRef');
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  catalogRefIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'catalogRef', 0, true, 0, true);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  collectionRef(FilterQuery<CollectionNodeModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'collectionRef');
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
  collectionRefIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'collectionRef', 0, true, 0, true);
    });
  }
}

extension InventoryItemModelQuerySortBy
    on QueryBuilder<InventoryItemModel, InventoryItemModel, QSortBy> {
  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByActualPurchasePrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualPurchasePrice', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByActualPurchasePriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualPurchasePrice', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByActualSellPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualSellPrice', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByActualSellPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualSellPrice', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByCatalogId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogId', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByCatalogIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogId', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByCatalogItemCode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogItemCode', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByCatalogItemCodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogItemCode', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByCatalogName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogName', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByCatalogNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogName', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByChildrenCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'childrenCount', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByChildrenCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'childrenCount', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByCollectionId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'collectionId', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByCollectionIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'collectionId', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByConditionNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'conditionNotes', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByConditionNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'conditionNotes', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByIsComplete() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isComplete', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByIsCompleteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isComplete', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByParentId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'parentId', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByParentIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'parentId', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByQuantity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quantity', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByQuantityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quantity', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension InventoryItemModelQuerySortThenBy
    on QueryBuilder<InventoryItemModel, InventoryItemModel, QSortThenBy> {
  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByActualPurchasePrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualPurchasePrice', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByActualPurchasePriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualPurchasePrice', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByActualSellPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualSellPrice', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByActualSellPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualSellPrice', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByCatalogId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogId', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByCatalogIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogId', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByCatalogItemCode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogItemCode', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByCatalogItemCodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogItemCode', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByCatalogName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogName', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByCatalogNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogName', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByChildrenCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'childrenCount', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByChildrenCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'childrenCount', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByCollectionId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'collectionId', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByCollectionIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'collectionId', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByConditionNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'conditionNotes', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByConditionNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'conditionNotes', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByIsComplete() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isComplete', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByIsCompleteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isComplete', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByParentId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'parentId', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByParentIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'parentId', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByQuantity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quantity', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByQuantityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quantity', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterSortBy>
  thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension InventoryItemModelQueryWhereDistinct
    on QueryBuilder<InventoryItemModel, InventoryItemModel, QDistinct> {
  QueryBuilder<InventoryItemModel, InventoryItemModel, QDistinct>
  distinctByActualPurchasePrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'actualPurchasePrice');
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QDistinct>
  distinctByActualSellPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'actualSellPrice');
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QDistinct>
  distinctByCatalogId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'catalogId');
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QDistinct>
  distinctByCatalogItemCode({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'catalogItemCode',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QDistinct>
  distinctByCatalogName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'catalogName', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QDistinct>
  distinctByChildrenCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'childrenCount');
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QDistinct>
  distinctByCollectionId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'collectionId');
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QDistinct>
  distinctByConditionNotes({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'conditionNotes',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QDistinct>
  distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QDistinct>
  distinctByIsComplete() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isComplete');
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QDistinct>
  distinctByParentId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'parentId');
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QDistinct>
  distinctByQuantity() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'quantity');
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QDistinct>
  distinctByStatus({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QDistinct>
  distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }
}

extension InventoryItemModelQueryProperty
    on QueryBuilder<InventoryItemModel, InventoryItemModel, QQueryProperty> {
  QueryBuilder<InventoryItemModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<InventoryItemModel, int?, QQueryOperations>
  actualPurchasePriceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'actualPurchasePrice');
    });
  }

  QueryBuilder<InventoryItemModel, int?, QQueryOperations>
  actualSellPriceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'actualSellPrice');
    });
  }

  QueryBuilder<InventoryItemModel, int?, QQueryOperations> catalogIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'catalogId');
    });
  }

  QueryBuilder<InventoryItemModel, String?, QQueryOperations>
  catalogItemCodeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'catalogItemCode');
    });
  }

  QueryBuilder<InventoryItemModel, String?, QQueryOperations>
  catalogNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'catalogName');
    });
  }

  QueryBuilder<InventoryItemModel, int, QQueryOperations>
  childrenCountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'childrenCount');
    });
  }

  QueryBuilder<InventoryItemModel, int?, QQueryOperations>
  collectionIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'collectionId');
    });
  }

  QueryBuilder<InventoryItemModel, String?, QQueryOperations>
  conditionNotesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'conditionNotes');
    });
  }

  QueryBuilder<InventoryItemModel, DateTime, QQueryOperations>
  createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<InventoryItemModel, bool, QQueryOperations>
  isCompleteProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isComplete');
    });
  }

  QueryBuilder<InventoryItemModel, int?, QQueryOperations> parentIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'parentId');
    });
  }

  QueryBuilder<InventoryItemModel, int, QQueryOperations> quantityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'quantity');
    });
  }

  QueryBuilder<InventoryItemModel, LifecycleStatus?, QQueryOperations>
  statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<InventoryItemModel, DateTime, QQueryOperations>
  updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }
}
