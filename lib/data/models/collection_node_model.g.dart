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
    r'cachedNewPrice': PropertySchema(
      id: 0,
      name: r'cachedNewPrice',
      type: IsarType.long,
    ),
    r'cachedPhotoUrl': PropertySchema(
      id: 1,
      name: r'cachedPhotoUrl',
      type: IsarType.string,
    ),
    r'cachedProgress': PropertySchema(
      id: 2,
      name: r'cachedProgress',
      type: IsarType.long,
    ),
    r'cachedUsedPrice': PropertySchema(
      id: 3,
      name: r'cachedUsedPrice',
      type: IsarType.long,
    ),
    r'logicalType': PropertySchema(
      id: 4,
      name: r'logicalType',
      type: IsarType.string,
      enumMap: _CollectionNodeModellogicalTypeEnumValueMap,
    ),
    r'name': PropertySchema(id: 5, name: r'name', type: IsarType.string),
    r'targetCollectionQty': PropertySchema(
      id: 6,
      name: r'targetCollectionQty',
      type: IsarType.long,
    ),
  },

  estimateSize: _collectionNodeModelEstimateSize,
  serialize: _collectionNodeModelSerialize,
  deserialize: _collectionNodeModelDeserialize,
  deserializeProp: _collectionNodeModelDeserializeProp,
  idName: r'id',
  indexes: {},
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
    final value = object.cachedPhotoUrl;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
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
  writer.writeLong(offsets[0], object.cachedNewPrice);
  writer.writeString(offsets[1], object.cachedPhotoUrl);
  writer.writeLong(offsets[2], object.cachedProgress);
  writer.writeLong(offsets[3], object.cachedUsedPrice);
  writer.writeString(offsets[4], object.logicalType.name);
  writer.writeString(offsets[5], object.name);
  writer.writeLong(offsets[6], object.targetCollectionQty);
}

CollectionNodeModel _collectionNodeModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CollectionNodeModel();
  object.cachedNewPrice = reader.readLongOrNull(offsets[0]);
  object.cachedPhotoUrl = reader.readStringOrNull(offsets[1]);
  object.cachedProgress = reader.readLong(offsets[2]);
  object.cachedUsedPrice = reader.readLongOrNull(offsets[3]);
  object.id = id;
  object.logicalType =
      _CollectionNodeModellogicalTypeValueEnumMap[reader.readStringOrNull(
        offsets[4],
      )] ??
      LogicalType.and;
  object.name = reader.readString(offsets[5]);
  object.targetCollectionQty = reader.readLong(offsets[6]);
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
      return (reader.readLongOrNull(offset)) as P;
    case 1:
      return (reader.readStringOrNull(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readLongOrNull(offset)) as P;
    case 4:
      return (_CollectionNodeModellogicalTypeValueEnumMap[reader
                  .readStringOrNull(offset)] ??
              LogicalType.and)
          as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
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
  return [object.consistsOf, object.partOf, object.catalogRef];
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
}

extension CollectionNodeModelQueryFilter
    on
        QueryBuilder<
          CollectionNodeModel,
          CollectionNodeModel,
          QFilterCondition
        > {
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
}

extension CollectionNodeModelQuerySortThenBy
    on QueryBuilder<CollectionNodeModel, CollectionNodeModel, QSortThenBy> {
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
}

extension CollectionNodeModelQueryWhereDistinct
    on QueryBuilder<CollectionNodeModel, CollectionNodeModel, QDistinct> {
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
  distinctByTargetCollectionQty() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'targetCollectionQty');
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

  QueryBuilder<CollectionNodeModel, int, QQueryOperations>
  targetCollectionQtyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'targetCollectionQty');
    });
  }
}
