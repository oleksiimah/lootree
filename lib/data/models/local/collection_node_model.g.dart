// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collection_node_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCollectionNodeModelCollection on Isar {
  IsarCollection<CollectionNodeModel> get collectionNodeModels =>
      this.collection();
}

const CollectionNodeModelSchema = CollectionSchema(
  name: r'CollectionNodeModel',
  id: 7574480931874907370,
  properties: {
    r'cachedItemCode': PropertySchema(
      id: 0,
      name: r'cachedItemCode',
      type: IsarType.string,
    ),
    r'cachedNewPrice': PropertySchema(
      id: 1,
      name: r'cachedNewPrice',
      type: IsarType.long,
    ),
    r'cachedPhotoUrl': PropertySchema(
      id: 2,
      name: r'cachedPhotoUrl',
      type: IsarType.string,
    ),
    r'cachedProgress': PropertySchema(
      id: 3,
      name: r'cachedProgress',
      type: IsarType.long,
    ),
    r'cachedUsedPrice': PropertySchema(
      id: 4,
      name: r'cachedUsedPrice',
      type: IsarType.long,
    ),
    r'catalogId': PropertySchema(
      id: 5,
      name: r'catalogId',
      type: IsarType.long,
    ),
    r'createdAt': PropertySchema(
      id: 6,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'depthLevel': PropertySchema(
      id: 7,
      name: r'depthLevel',
      type: IsarType.long,
    ),
    r'fullPath': PropertySchema(
      id: 8,
      name: r'fullPath',
      type: IsarType.string,
    ),
    r'logicalType': PropertySchema(
      id: 9,
      name: r'logicalType',
      type: IsarType.string,
      enumMap: _CollectionNodeModellogicalTypeEnumValueMap,
    ),
    r'name': PropertySchema(id: 10, name: r'name', type: IsarType.string),
    r'parentId': PropertySchema(id: 11, name: r'parentId', type: IsarType.long),
    r'targetCollectionQty': PropertySchema(
      id: 12,
      name: r'targetCollectionQty',
      type: IsarType.long,
    ),
    r'updatedAt': PropertySchema(
      id: 13,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
  },

  estimateSize: _collectionNodeModelEstimateSize,
  serialize: _collectionNodeModelSerialize,
  deserialize: _collectionNodeModelDeserialize,
  deserializeProp: _collectionNodeModelDeserializeProp,
  idName: r'id',
  indexes: {
    r'cachedItemCode': IndexSchema(
      id: 7867214618404541018,
      name: r'cachedItemCode',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'cachedItemCode',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'logicalType': IndexSchema(
      id: -8741275572442233214,
      name: r'logicalType',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'logicalType',
          type: IndexType.hash,
          caseSensitive: true,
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
    r'depthLevel': IndexSchema(
      id: -8247511934984549671,
      name: r'depthLevel',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'depthLevel',
          type: IndexType.value,
          caseSensitive: false,
        ),
      ],
    ),
  },
  links: {
    r'consistsOf': LinkSchema(
      id: 1813321283645778390,
      name: r'consistsOf',
      target: r'CollectionNodeModel',
      single: false,
    ),
    r'partOf': LinkSchema(
      id: 525007325223265652,
      name: r'partOf',
      target: r'CollectionNodeModel',
      single: true,
      linkName: r'consistsOf',
    ),
    r'inventoryItems': LinkSchema(
      id: 2642402916182179377,
      name: r'inventoryItems',
      target: r'InventoryItemModel',
      single: false,
      linkName: r'collectionRef',
    ),
    r'catalogRef': LinkSchema(
      id: -4046844769630263382,
      name: r'catalogRef',
      target: r'CatalogItemModel',
      single: true,
    ),
  },
  embeddedSchemas: {},

  getId: _collectionNodeModelGetId,
  getLinks: _collectionNodeModelGetLinks,
  attach: _collectionNodeModelAttach,
  version: '3.3.2',
);

int _collectionNodeModelEstimateSize(
  CollectionNodeModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.cachedItemCode;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.cachedPhotoUrl;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.fullPath.length * 3;
  bytesCount += 3 + object.logicalType.name.length * 3;
  bytesCount += 3 + object.name.length * 3;
  return bytesCount;
}

void _collectionNodeModelSerialize(
  CollectionNodeModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.cachedItemCode);
  writer.writeLong(offsets[1], object.cachedNewPrice);
  writer.writeString(offsets[2], object.cachedPhotoUrl);
  writer.writeLong(offsets[3], object.cachedProgress);
  writer.writeLong(offsets[4], object.cachedUsedPrice);
  writer.writeLong(offsets[5], object.catalogId);
  writer.writeDateTime(offsets[6], object.createdAt);
  writer.writeLong(offsets[7], object.depthLevel);
  writer.writeString(offsets[8], object.fullPath);
  writer.writeString(offsets[9], object.logicalType.name);
  writer.writeString(offsets[10], object.name);
  writer.writeLong(offsets[11], object.parentId);
  writer.writeLong(offsets[12], object.targetCollectionQty);
  writer.writeDateTime(offsets[13], object.updatedAt);
}

CollectionNodeModel _collectionNodeModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CollectionNodeModel();
  object.cachedItemCode = reader.readStringOrNull(offsets[0]);
  object.cachedNewPrice = reader.readLongOrNull(offsets[1]);
  object.cachedPhotoUrl = reader.readStringOrNull(offsets[2]);
  object.cachedProgress = reader.readLong(offsets[3]);
  object.cachedUsedPrice = reader.readLongOrNull(offsets[4]);
  object.catalogId = reader.readLongOrNull(offsets[5]);
  object.createdAt = reader.readDateTime(offsets[6]);
  object.depthLevel = reader.readLong(offsets[7]);
  object.fullPath = reader.readString(offsets[8]);
  object.id = id;
  object.logicalType =
      _CollectionNodeModellogicalTypeValueEnumMap[reader.readStringOrNull(
        offsets[9],
      )] ??
      LogicalType.and;
  object.name = reader.readString(offsets[10]);
  object.parentId = reader.readLongOrNull(offsets[11]);
  object.targetCollectionQty = reader.readLong(offsets[12]);
  object.updatedAt = reader.readDateTime(offsets[13]);
  return object;
}

P _collectionNodeModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset)) as P;
    case 1:
      return (reader.readLongOrNull(offset)) as P;
    case 2:
      return (reader.readStringOrNull(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readLongOrNull(offset)) as P;
    case 5:
      return (reader.readLongOrNull(offset)) as P;
    case 6:
      return (reader.readDateTime(offset)) as P;
    case 7:
      return (reader.readLong(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (_CollectionNodeModellogicalTypeValueEnumMap[reader
                  .readStringOrNull(offset)] ??
              LogicalType.and)
          as P;
    case 10:
      return (reader.readString(offset)) as P;
    case 11:
      return (reader.readLongOrNull(offset)) as P;
    case 12:
      return (reader.readLong(offset)) as P;
    case 13:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _CollectionNodeModellogicalTypeEnumValueMap = {
  r'and': r'and',
  r'or': r'or',
  r'leaf': r'leaf',
};
const _CollectionNodeModellogicalTypeValueEnumMap = {
  r'and': LogicalType.and,
  r'or': LogicalType.or,
  r'leaf': LogicalType.leaf,
};

Id _collectionNodeModelGetId(CollectionNodeModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _collectionNodeModelGetLinks(
  CollectionNodeModel object,
) {
  return [
    object.consistsOf,
    object.partOf,
    object.inventoryItems,
    object.catalogRef,
  ];
}

void _collectionNodeModelAttach(
  IsarCollection<dynamic> col,
  Id id,
  CollectionNodeModel object,
) {
  object.id = id;
  object.consistsOf.attach(
    col,
    col.isar.collection<CollectionNodeModel>(),
    r'consistsOf',
    id,
  );
  object.partOf.attach(
    col,
    col.isar.collection<CollectionNodeModel>(),
    r'partOf',
    id,
  );
  object.inventoryItems.attach(
    col,
    col.isar.collection<InventoryItemModel>(),
    r'inventoryItems',
    id,
  );
  object.catalogRef.attach(
    col,
    col.isar.collection<CatalogItemModel>(),
    r'catalogRef',
    id,
  );
}

extension CollectionNodeModelQueryWhereSort
    on QueryBuilder<CollectionNodeModel, CollectionNodeModel, QWhere> {
  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhere>
  anyParentId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'parentId'),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhere>
  anyCatalogId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'catalogId'),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhere>
  anyDepthLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'depthLevel'),
      );
    });
  }
}

extension CollectionNodeModelQueryWhere
    on QueryBuilder<CollectionNodeModel, CollectionNodeModel, QWhereClause> {
  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
  idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
  cachedItemCodeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'cachedItemCode', value: [null]),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
  cachedItemCodeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'cachedItemCode',
          lower: [null],
          includeLower: false,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
  cachedItemCodeEqualTo(String? cachedItemCode) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(
          indexName: r'cachedItemCode',
          value: [cachedItemCode],
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
  cachedItemCodeNotEqualTo(String? cachedItemCode) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'cachedItemCode',
                lower: [],
                upper: [cachedItemCode],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'cachedItemCode',
                lower: [cachedItemCode],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'cachedItemCode',
                lower: [cachedItemCode],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'cachedItemCode',
                lower: [],
                upper: [cachedItemCode],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
  logicalTypeEqualTo(LogicalType logicalType) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(
          indexName: r'logicalType',
          value: [logicalType],
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
  logicalTypeNotEqualTo(LogicalType logicalType) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'logicalType',
                lower: [],
                upper: [logicalType],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'logicalType',
                lower: [logicalType],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'logicalType',
                lower: [logicalType],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'logicalType',
                lower: [],
                upper: [logicalType],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
  parentIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'parentId', value: [null]),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
  parentIdEqualTo(int? parentId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'parentId', value: [parentId]),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
  catalogIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'catalogId', value: [null]),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
  catalogIdEqualTo(int? catalogId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'catalogId', value: [catalogId]),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
  depthLevelEqualTo(int depthLevel) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'depthLevel', value: [depthLevel]),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
  depthLevelNotEqualTo(int depthLevel) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'depthLevel',
                lower: [],
                upper: [depthLevel],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'depthLevel',
                lower: [depthLevel],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'depthLevel',
                lower: [depthLevel],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'depthLevel',
                lower: [],
                upper: [depthLevel],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
  depthLevelGreaterThan(int depthLevel, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'depthLevel',
          lower: [depthLevel],
          includeLower: include,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
  depthLevelLessThan(int depthLevel, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'depthLevel',
          lower: [],
          upper: [depthLevel],
          includeUpper: include,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterWhereClause>
  depthLevelBetween(
    int lowerDepthLevel,
    int upperDepthLevel, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'depthLevel',
          lower: [lowerDepthLevel],
          includeLower: includeLower,
          upper: [upperDepthLevel],
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension CollectionNodeModelQueryFilter
    on
        QueryBuilder<
          CollectionNodeModel,
          CollectionNodeModel,
          QFilterCondition
        > {
  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedItemCodeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'cachedItemCode'),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedItemCodeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'cachedItemCode'),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedItemCodeEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'cachedItemCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedItemCodeGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'cachedItemCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedItemCodeLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'cachedItemCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedItemCodeBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'cachedItemCode',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedItemCodeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'cachedItemCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedItemCodeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'cachedItemCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedItemCodeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'cachedItemCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedItemCodeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'cachedItemCode',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedItemCodeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'cachedItemCode', value: ''),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedItemCodeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'cachedItemCode', value: ''),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedNewPriceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'cachedNewPrice'),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedNewPriceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'cachedNewPrice'),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedNewPriceEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'cachedNewPrice', value: value),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedNewPriceGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'cachedNewPrice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedNewPriceLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'cachedNewPrice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedNewPriceBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'cachedNewPrice',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedPhotoUrlIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'cachedPhotoUrl'),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedPhotoUrlIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'cachedPhotoUrl'),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedPhotoUrlEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'cachedPhotoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedPhotoUrlGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'cachedPhotoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedPhotoUrlLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'cachedPhotoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedPhotoUrlBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'cachedPhotoUrl',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedPhotoUrlStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'cachedPhotoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedPhotoUrlEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'cachedPhotoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedPhotoUrlContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'cachedPhotoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedPhotoUrlMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'cachedPhotoUrl',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedPhotoUrlIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'cachedPhotoUrl', value: ''),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedPhotoUrlIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'cachedPhotoUrl', value: ''),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedProgressEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'cachedProgress', value: value),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedProgressGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'cachedProgress',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedProgressLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'cachedProgress',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedProgressBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'cachedProgress',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedUsedPriceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'cachedUsedPrice'),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedUsedPriceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'cachedUsedPrice'),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedUsedPriceEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'cachedUsedPrice', value: value),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedUsedPriceGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'cachedUsedPrice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedUsedPriceLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'cachedUsedPrice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  cachedUsedPriceBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'cachedUsedPrice',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  catalogIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'catalogId'),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  catalogIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'catalogId'),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  catalogIdEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'catalogId', value: value),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'createdAt', value: value),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  depthLevelEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'depthLevel', value: value),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  depthLevelGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'depthLevel',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  depthLevelLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'depthLevel',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  depthLevelBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'depthLevel',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  fullPathEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'fullPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  fullPathGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'fullPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  fullPathLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'fullPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  fullPathBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'fullPath',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  fullPathStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'fullPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  fullPathEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'fullPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  fullPathContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'fullPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  fullPathMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'fullPath',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  fullPathIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'fullPath', value: ''),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  fullPathIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'fullPath', value: ''),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  logicalTypeEqualTo(LogicalType value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'logicalType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  logicalTypeGreaterThan(
    LogicalType value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'logicalType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  logicalTypeLessThan(
    LogicalType value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'logicalType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  logicalTypeBetween(
    LogicalType lower,
    LogicalType upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'logicalType',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  logicalTypeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'logicalType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  logicalTypeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'logicalType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  logicalTypeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'logicalType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  logicalTypeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'logicalType',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  logicalTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'logicalType', value: ''),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  logicalTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'logicalType', value: ''),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  nameEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  nameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  nameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  nameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'name',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  nameStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  nameEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  nameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  nameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'name',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'name', value: ''),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'name', value: ''),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  parentIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'parentId'),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  parentIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'parentId'),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  parentIdEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'parentId', value: value),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  targetCollectionQtyEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'targetCollectionQty', value: value),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  targetCollectionQtyGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'targetCollectionQty',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  targetCollectionQtyLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'targetCollectionQty',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  targetCollectionQtyBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'targetCollectionQty',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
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

extension CollectionNodeModelQueryObject
    on
        QueryBuilder<
          CollectionNodeModel,
          CollectionNodeModel,
          QFilterCondition
        > {}

extension CollectionNodeModelQueryLinks
    on
        QueryBuilder<
          CollectionNodeModel,
          CollectionNodeModel,
          QFilterCondition
        > {
  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  consistsOf(FilterQuery<CollectionNodeModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'consistsOf');
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  consistsOfLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', length, true, length, true);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  consistsOfIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', 0, true, 0, true);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  consistsOfIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', 0, false, 999999, true);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  consistsOfLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', 0, true, length, include);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  consistsOfLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', length, include, 999999, true);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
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

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  partOf(FilterQuery<CollectionNodeModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'partOf');
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  partOfIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'partOf', 0, true, 0, true);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  inventoryItems(FilterQuery<InventoryItemModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'inventoryItems');
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  inventoryItemsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'inventoryItems', length, true, length, true);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  inventoryItemsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'inventoryItems', 0, true, 0, true);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  inventoryItemsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'inventoryItems', 0, false, 999999, true);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  inventoryItemsLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'inventoryItems', 0, true, length, include);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  inventoryItemsLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'inventoryItems', length, include, 999999, true);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  inventoryItemsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(
        r'inventoryItems',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  catalogRef(FilterQuery<CatalogItemModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'catalogRef');
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterFilterCondition>
  catalogRefIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'catalogRef', 0, true, 0, true);
    });
  }
}

extension CollectionNodeModelQuerySortBy
    on QueryBuilder<CollectionNodeModel, CollectionNodeModel, QSortBy> {
  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByCachedItemCode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedItemCode', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByCachedItemCodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedItemCode', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByCachedNewPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedNewPrice', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByCachedNewPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedNewPrice', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByCachedPhotoUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedPhotoUrl', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByCachedPhotoUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedPhotoUrl', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByCachedProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedProgress', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByCachedProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedProgress', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByCachedUsedPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedUsedPrice', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByCachedUsedPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedUsedPrice', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByCatalogId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogId', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByCatalogIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogId', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByDepthLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'depthLevel', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByDepthLevelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'depthLevel', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByFullPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fullPath', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByFullPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fullPath', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByLogicalType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'logicalType', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByLogicalTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'logicalType', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByParentId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'parentId', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByParentIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'parentId', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByTargetCollectionQty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetCollectionQty', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByTargetCollectionQtyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetCollectionQty', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension CollectionNodeModelQuerySortThenBy
    on QueryBuilder<CollectionNodeModel, CollectionNodeModel, QSortThenBy> {
  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByCachedItemCode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedItemCode', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByCachedItemCodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedItemCode', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByCachedNewPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedNewPrice', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByCachedNewPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedNewPrice', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByCachedPhotoUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedPhotoUrl', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByCachedPhotoUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedPhotoUrl', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByCachedProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedProgress', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByCachedProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedProgress', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByCachedUsedPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedUsedPrice', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByCachedUsedPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedUsedPrice', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByCatalogId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogId', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByCatalogIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogId', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByDepthLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'depthLevel', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByDepthLevelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'depthLevel', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByFullPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fullPath', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByFullPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fullPath', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByLogicalType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'logicalType', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByLogicalTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'logicalType', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByParentId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'parentId', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByParentIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'parentId', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByTargetCollectionQty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetCollectionQty', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByTargetCollectionQtyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetCollectionQty', Sort.desc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QAfterSortBy>
  thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension CollectionNodeModelQueryWhereDistinct
    on QueryBuilder<CollectionNodeModel, CollectionNodeModel, QDistinct> {
  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QDistinct>
  distinctByCachedItemCode({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'cachedItemCode',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QDistinct>
  distinctByCachedNewPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cachedNewPrice');
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QDistinct>
  distinctByCachedPhotoUrl({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'cachedPhotoUrl',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QDistinct>
  distinctByCachedProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cachedProgress');
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QDistinct>
  distinctByCachedUsedPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cachedUsedPrice');
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QDistinct>
  distinctByCatalogId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'catalogId');
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QDistinct>
  distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QDistinct>
  distinctByDepthLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'depthLevel');
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QDistinct>
  distinctByFullPath({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fullPath', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QDistinct>
  distinctByLogicalType({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'logicalType', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QDistinct>
  distinctByName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'name', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QDistinct>
  distinctByParentId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'parentId');
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QDistinct>
  distinctByTargetCollectionQty() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'targetCollectionQty');
    });
  }

  QueryBuilder<CollectionNodeModel, CollectionNodeModel, QDistinct>
  distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }
}

extension CollectionNodeModelQueryProperty
    on QueryBuilder<CollectionNodeModel, CollectionNodeModel, QQueryProperty> {
  QueryBuilder<CollectionNodeModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<CollectionNodeModel, String?, QQueryOperations>
  cachedItemCodeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cachedItemCode');
    });
  }

  QueryBuilder<CollectionNodeModel, int?, QQueryOperations>
  cachedNewPriceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cachedNewPrice');
    });
  }

  QueryBuilder<CollectionNodeModel, String?, QQueryOperations>
  cachedPhotoUrlProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cachedPhotoUrl');
    });
  }

  QueryBuilder<CollectionNodeModel, int, QQueryOperations>
  cachedProgressProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cachedProgress');
    });
  }

  QueryBuilder<CollectionNodeModel, int?, QQueryOperations>
  cachedUsedPriceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cachedUsedPrice');
    });
  }

  QueryBuilder<CollectionNodeModel, int?, QQueryOperations>
  catalogIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'catalogId');
    });
  }

  QueryBuilder<CollectionNodeModel, DateTime, QQueryOperations>
  createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<CollectionNodeModel, int, QQueryOperations>
  depthLevelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'depthLevel');
    });
  }

  QueryBuilder<CollectionNodeModel, String, QQueryOperations>
  fullPathProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fullPath');
    });
  }

  QueryBuilder<CollectionNodeModel, LogicalType, QQueryOperations>
  logicalTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'logicalType');
    });
  }

  QueryBuilder<CollectionNodeModel, String, QQueryOperations> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'name');
    });
  }

  QueryBuilder<CollectionNodeModel, int?, QQueryOperations> parentIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'parentId');
    });
  }

  QueryBuilder<CollectionNodeModel, int, QQueryOperations>
  targetCollectionQtyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'targetCollectionQty');
    });
  }

  QueryBuilder<CollectionNodeModel, DateTime, QQueryOperations>
  updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }
}
