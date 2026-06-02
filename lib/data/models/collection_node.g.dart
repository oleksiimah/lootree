// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collection_node.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCollectionNodeCollection on Isar {
  IsarCollection<CollectionNode> get collectionNodes => this.collection();
}

const CollectionNodeSchema = CollectionSchema(
  name: r'CollectionNode',
  id: -1971866461181836094,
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
    r'displayNewPrice': PropertySchema(
      id: 4,
      name: r'displayNewPrice',
      type: IsarType.long,
    ),
    r'displayPhotoUrl': PropertySchema(
      id: 5,
      name: r'displayPhotoUrl',
      type: IsarType.string,
    ),
    r'displayUsedPrice': PropertySchema(
      id: 6,
      name: r'displayUsedPrice',
      type: IsarType.long,
    ),
    r'logicalType': PropertySchema(
      id: 7,
      name: r'logicalType',
      type: IsarType.string,
      enumMap: _CollectionNodelogicalTypeEnumValueMap,
    ),
    r'name': PropertySchema(id: 8, name: r'name', type: IsarType.string),
    r'targetCollectionQty': PropertySchema(
      id: 9,
      name: r'targetCollectionQty',
      type: IsarType.long,
    ),
  },

  estimateSize: _collectionNodeEstimateSize,
  serialize: _collectionNodeSerialize,
  deserialize: _collectionNodeDeserialize,
  deserializeProp: _collectionNodeDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {
    r'consistsOf': LinkSchema(
      id: -1643418215328116246,
      name: r'consistsOf',
      target: r'CollectionNode',
      single: false,
    ),
    r'partOf': LinkSchema(
      id: 1996029094230554844,
      name: r'partOf',
      target: r'CollectionNode',
      single: true,
      linkName: r'consistsOf',
    ),
    r'catalogRef': LinkSchema(
      id: 7258512420401891643,
      name: r'catalogRef',
      target: r'CatalogItem',
      single: true,
    ),
  },
  embeddedSchemas: {},

  getId: _collectionNodeGetId,
  getLinks: _collectionNodeGetLinks,
  attach: _collectionNodeAttach,
  version: '3.3.2',
);

int _collectionNodeEstimateSize(
  CollectionNode object,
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
  {
    final value = object.displayPhotoUrl;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.logicalType.name.length * 3;
  bytesCount += 3 + object.name.length * 3;
  return bytesCount;
}

void _collectionNodeSerialize(
  CollectionNode object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.cachedNewPrice);
  writer.writeString(offsets[1], object.cachedPhotoUrl);
  writer.writeLong(offsets[2], object.cachedProgress);
  writer.writeLong(offsets[3], object.cachedUsedPrice);
  writer.writeLong(offsets[4], object.displayNewPrice);
  writer.writeString(offsets[5], object.displayPhotoUrl);
  writer.writeLong(offsets[6], object.displayUsedPrice);
  writer.writeString(offsets[7], object.logicalType.name);
  writer.writeString(offsets[8], object.name);
  writer.writeLong(offsets[9], object.targetCollectionQty);
}

CollectionNode _collectionNodeDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CollectionNode();
  object.cachedNewPrice = reader.readLongOrNull(offsets[0]);
  object.cachedPhotoUrl = reader.readStringOrNull(offsets[1]);
  object.cachedProgress = reader.readLong(offsets[2]);
  object.cachedUsedPrice = reader.readLongOrNull(offsets[3]);
  object.id = id;
  object.logicalType =
      _CollectionNodelogicalTypeValueEnumMap[reader.readStringOrNull(
        offsets[7],
      )] ??
      LogicalType.and;
  object.name = reader.readString(offsets[8]);
  object.targetCollectionQty = reader.readLong(offsets[9]);
  return object;
}

P _collectionNodeDeserializeProp<P>(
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
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readStringOrNull(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (_CollectionNodelogicalTypeValueEnumMap[reader.readStringOrNull(
                offset,
              )] ??
              LogicalType.and)
          as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _CollectionNodelogicalTypeEnumValueMap = {
  r'and': r'and',
  r'or': r'or',
  r'leaf': r'leaf',
};
const _CollectionNodelogicalTypeValueEnumMap = {
  r'and': LogicalType.and,
  r'or': LogicalType.or,
  r'leaf': LogicalType.leaf,
};

Id _collectionNodeGetId(CollectionNode object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _collectionNodeGetLinks(CollectionNode object) {
  return [object.consistsOf, object.partOf, object.catalogRef];
}

void _collectionNodeAttach(
  IsarCollection<dynamic> col,
  Id id,
  CollectionNode object,
) {
  object.id = id;
  object.consistsOf.attach(
    col,
    col.isar.collection<CollectionNode>(),
    r'consistsOf',
    id,
  );
  object.partOf.attach(
    col,
    col.isar.collection<CollectionNode>(),
    r'partOf',
    id,
  );
  object.catalogRef.attach(
    col,
    col.isar.collection<CatalogItem>(),
    r'catalogRef',
    id,
  );
}

extension CollectionNodeQueryWhereSort
    on QueryBuilder<CollectionNode, CollectionNode, QWhere> {
  QueryBuilder<CollectionNode, CollectionNode, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension CollectionNodeQueryWhere
    on QueryBuilder<CollectionNode, CollectionNode, QWhereClause> {
  QueryBuilder<CollectionNode, CollectionNode, QAfterWhereClause> idEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterWhereClause> idNotEqualTo(
    Id id,
  ) {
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterWhereClause> idBetween(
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

extension CollectionNodeQueryFilter
    on QueryBuilder<CollectionNode, CollectionNode, QFilterCondition> {
  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  cachedNewPriceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'cachedNewPrice'),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  cachedNewPriceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'cachedNewPrice'),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  cachedNewPriceEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'cachedNewPrice', value: value),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  cachedPhotoUrlIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'cachedPhotoUrl'),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  cachedPhotoUrlIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'cachedPhotoUrl'),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  cachedPhotoUrlIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'cachedPhotoUrl', value: ''),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  cachedPhotoUrlIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'cachedPhotoUrl', value: ''),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  cachedProgressEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'cachedProgress', value: value),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  cachedUsedPriceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'cachedUsedPrice'),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  cachedUsedPriceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'cachedUsedPrice'),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  cachedUsedPriceEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'cachedUsedPrice', value: value),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  displayNewPriceEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'displayNewPrice', value: value),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  displayNewPriceGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'displayNewPrice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  displayNewPriceLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'displayNewPrice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  displayNewPriceBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'displayNewPrice',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  displayPhotoUrlIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'displayPhotoUrl'),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  displayPhotoUrlIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'displayPhotoUrl'),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  displayPhotoUrlEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'displayPhotoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  displayPhotoUrlGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'displayPhotoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  displayPhotoUrlLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'displayPhotoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  displayPhotoUrlBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'displayPhotoUrl',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  displayPhotoUrlStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'displayPhotoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  displayPhotoUrlEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'displayPhotoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  displayPhotoUrlContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'displayPhotoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  displayPhotoUrlMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'displayPhotoUrl',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  displayPhotoUrlIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'displayPhotoUrl', value: ''),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  displayPhotoUrlIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'displayPhotoUrl', value: ''),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  displayUsedPriceEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'displayUsedPrice', value: value),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  displayUsedPriceGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'displayUsedPrice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  displayUsedPriceLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'displayUsedPrice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  displayUsedPriceBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'displayUsedPrice',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition> idBetween(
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  logicalTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'logicalType', value: ''),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  logicalTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'logicalType', value: ''),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'name', value: ''),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'name', value: ''),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  targetCollectionQtyEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'targetCollectionQty', value: value),
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

extension CollectionNodeQueryObject
    on QueryBuilder<CollectionNode, CollectionNode, QFilterCondition> {}

extension CollectionNodeQueryLinks
    on QueryBuilder<CollectionNode, CollectionNode, QFilterCondition> {
  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  consistsOf(FilterQuery<CollectionNode> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'consistsOf');
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  consistsOfLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', length, true, length, true);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  consistsOfIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', 0, true, 0, true);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  consistsOfIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', 0, false, 999999, true);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  consistsOfLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', 0, true, length, include);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  consistsOfLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', length, include, 999999, true);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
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

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition> partOf(
    FilterQuery<CollectionNode> q,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'partOf');
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  partOfIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'partOf', 0, true, 0, true);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  catalogRef(FilterQuery<CatalogItem> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'catalogRef');
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterFilterCondition>
  catalogRefIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'catalogRef', 0, true, 0, true);
    });
  }
}

extension CollectionNodeQuerySortBy
    on QueryBuilder<CollectionNode, CollectionNode, QSortBy> {
  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  sortByCachedNewPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedNewPrice', Sort.asc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  sortByCachedNewPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedNewPrice', Sort.desc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  sortByCachedPhotoUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedPhotoUrl', Sort.asc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  sortByCachedPhotoUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedPhotoUrl', Sort.desc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  sortByCachedProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedProgress', Sort.asc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  sortByCachedProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedProgress', Sort.desc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  sortByCachedUsedPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedUsedPrice', Sort.asc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  sortByCachedUsedPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedUsedPrice', Sort.desc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  sortByDisplayNewPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'displayNewPrice', Sort.asc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  sortByDisplayNewPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'displayNewPrice', Sort.desc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  sortByDisplayPhotoUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'displayPhotoUrl', Sort.asc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  sortByDisplayPhotoUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'displayPhotoUrl', Sort.desc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  sortByDisplayUsedPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'displayUsedPrice', Sort.asc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  sortByDisplayUsedPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'displayUsedPrice', Sort.desc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  sortByLogicalType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'logicalType', Sort.asc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  sortByLogicalTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'logicalType', Sort.desc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy> sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy> sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  sortByTargetCollectionQty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetCollectionQty', Sort.asc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  sortByTargetCollectionQtyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetCollectionQty', Sort.desc);
    });
  }
}

extension CollectionNodeQuerySortThenBy
    on QueryBuilder<CollectionNode, CollectionNode, QSortThenBy> {
  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  thenByCachedNewPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedNewPrice', Sort.asc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  thenByCachedNewPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedNewPrice', Sort.desc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  thenByCachedPhotoUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedPhotoUrl', Sort.asc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  thenByCachedPhotoUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedPhotoUrl', Sort.desc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  thenByCachedProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedProgress', Sort.asc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  thenByCachedProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedProgress', Sort.desc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  thenByCachedUsedPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedUsedPrice', Sort.asc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  thenByCachedUsedPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedUsedPrice', Sort.desc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  thenByDisplayNewPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'displayNewPrice', Sort.asc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  thenByDisplayNewPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'displayNewPrice', Sort.desc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  thenByDisplayPhotoUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'displayPhotoUrl', Sort.asc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  thenByDisplayPhotoUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'displayPhotoUrl', Sort.desc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  thenByDisplayUsedPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'displayUsedPrice', Sort.asc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  thenByDisplayUsedPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'displayUsedPrice', Sort.desc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  thenByLogicalType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'logicalType', Sort.asc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  thenByLogicalTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'logicalType', Sort.desc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy> thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy> thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  thenByTargetCollectionQty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetCollectionQty', Sort.asc);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QAfterSortBy>
  thenByTargetCollectionQtyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetCollectionQty', Sort.desc);
    });
  }
}

extension CollectionNodeQueryWhereDistinct
    on QueryBuilder<CollectionNode, CollectionNode, QDistinct> {
  QueryBuilder<CollectionNode, CollectionNode, QDistinct>
  distinctByCachedNewPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cachedNewPrice');
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QDistinct>
  distinctByCachedPhotoUrl({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'cachedPhotoUrl',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QDistinct>
  distinctByCachedProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cachedProgress');
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QDistinct>
  distinctByCachedUsedPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cachedUsedPrice');
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QDistinct>
  distinctByDisplayNewPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'displayNewPrice');
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QDistinct>
  distinctByDisplayPhotoUrl({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'displayPhotoUrl',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QDistinct>
  distinctByDisplayUsedPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'displayUsedPrice');
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QDistinct>
  distinctByLogicalType({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'logicalType', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QDistinct> distinctByName({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'name', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CollectionNode, CollectionNode, QDistinct>
  distinctByTargetCollectionQty() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'targetCollectionQty');
    });
  }
}

extension CollectionNodeQueryProperty
    on QueryBuilder<CollectionNode, CollectionNode, QQueryProperty> {
  QueryBuilder<CollectionNode, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<CollectionNode, int?, QQueryOperations>
  cachedNewPriceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cachedNewPrice');
    });
  }

  QueryBuilder<CollectionNode, String?, QQueryOperations>
  cachedPhotoUrlProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cachedPhotoUrl');
    });
  }

  QueryBuilder<CollectionNode, int, QQueryOperations> cachedProgressProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cachedProgress');
    });
  }

  QueryBuilder<CollectionNode, int?, QQueryOperations>
  cachedUsedPriceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cachedUsedPrice');
    });
  }

  QueryBuilder<CollectionNode, int, QQueryOperations>
  displayNewPriceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'displayNewPrice');
    });
  }

  QueryBuilder<CollectionNode, String?, QQueryOperations>
  displayPhotoUrlProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'displayPhotoUrl');
    });
  }

  QueryBuilder<CollectionNode, int, QQueryOperations>
  displayUsedPriceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'displayUsedPrice');
    });
  }

  QueryBuilder<CollectionNode, LogicalType, QQueryOperations>
  logicalTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'logicalType');
    });
  }

  QueryBuilder<CollectionNode, String, QQueryOperations> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'name');
    });
  }

  QueryBuilder<CollectionNode, int, QQueryOperations>
  targetCollectionQtyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'targetCollectionQty');
    });
  }
}
