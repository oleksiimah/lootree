// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_item_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCatalogItemModelCollection on Isar {
  IsarCollection<CatalogItemModel> get catalogItemModels => this.collection();
}

const CatalogItemModelSchema = CollectionSchema(
  name: r'CatalogItemModel',
  id: 855256791834256610,
  properties: {
    r'apiQuery': PropertySchema(
      id: 0,
      name: r'apiQuery',
      type: IsarType.string,
    ),
    r'defaultPurchasePrice': PropertySchema(
      id: 1,
      name: r'defaultPurchasePrice',
      type: IsarType.long,
    ),
    r'defaultSellPrice': PropertySchema(
      id: 2,
      name: r'defaultSellPrice',
      type: IsarType.long,
    ),
    r'itemCode': PropertySchema(
      id: 3,
      name: r'itemCode',
      type: IsarType.string,
    ),
    r'name': PropertySchema(id: 4, name: r'name', type: IsarType.string),
    r'newPrice': PropertySchema(id: 5, name: r'newPrice', type: IsarType.long),
    r'photoUrl': PropertySchema(
      id: 6,
      name: r'photoUrl',
      type: IsarType.string,
    ),
    r'sourceType': PropertySchema(
      id: 7,
      name: r'sourceType',
      type: IsarType.string,
      enumMap: _CatalogItemModelsourceTypeEnumValueMap,
    ),
    r'tags': PropertySchema(id: 8, name: r'tags', type: IsarType.stringList),
    r'usedPrice': PropertySchema(
      id: 9,
      name: r'usedPrice',
      type: IsarType.long,
    ),
  },

  estimateSize: _catalogItemModelEstimateSize,
  serialize: _catalogItemModelSerialize,
  deserialize: _catalogItemModelDeserialize,
  deserializeProp: _catalogItemModelDeserializeProp,
  idName: r'id',
  indexes: {
    r'itemCode': IndexSchema(
      id: -1692757059073837553,
      name: r'itemCode',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'itemCode',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {
    r'consistsOf': LinkSchema(
      id: 2516922047201005948,
      name: r'consistsOf',
      target: r'CatalogCompositionModel',
      single: false,
      linkName: r'parent',
    ),
    r'partOf': LinkSchema(
      id: -3951005082912960096,
      name: r'partOf',
      target: r'CatalogCompositionModel',
      single: false,
      linkName: r'child',
    ),
    r'inventoryInstances': LinkSchema(
      id: 5332068319632818661,
      name: r'inventoryInstances',
      target: r'InventoryItemModel',
      single: false,
      linkName: r'catalogRef',
    ),
  },
  embeddedSchemas: {},

  getId: _catalogItemModelGetId,
  getLinks: _catalogItemModelGetLinks,
  attach: _catalogItemModelAttach,
  version: '3.3.2',
);

int _catalogItemModelEstimateSize(
  CatalogItemModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.apiQuery;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.itemCode;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.name.length * 3;
  {
    final value = object.photoUrl;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.sourceType.name.length * 3;
  bytesCount += 3 + object.tags.length * 3;
  {
    for (var i = 0; i < object.tags.length; i++) {
      final value = object.tags[i];
      bytesCount += value.length * 3;
    }
  }
  return bytesCount;
}

void _catalogItemModelSerialize(
  CatalogItemModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.apiQuery);
  writer.writeLong(offsets[1], object.defaultPurchasePrice);
  writer.writeLong(offsets[2], object.defaultSellPrice);
  writer.writeString(offsets[3], object.itemCode);
  writer.writeString(offsets[4], object.name);
  writer.writeLong(offsets[5], object.newPrice);
  writer.writeString(offsets[6], object.photoUrl);
  writer.writeString(offsets[7], object.sourceType.name);
  writer.writeStringList(offsets[8], object.tags);
  writer.writeLong(offsets[9], object.usedPrice);
}

CatalogItemModel _catalogItemModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CatalogItemModel();
  object.apiQuery = reader.readStringOrNull(offsets[0]);
  object.defaultPurchasePrice = reader.readLongOrNull(offsets[1]);
  object.defaultSellPrice = reader.readLongOrNull(offsets[2]);
  object.id = id;
  object.itemCode = reader.readStringOrNull(offsets[3]);
  object.name = reader.readString(offsets[4]);
  object.newPrice = reader.readLongOrNull(offsets[5]);
  object.photoUrl = reader.readStringOrNull(offsets[6]);
  object.sourceType =
      _CatalogItemModelsourceTypeValueEnumMap[reader.readStringOrNull(
        offsets[7],
      )] ??
      SourceType.manual;
  object.tags = reader.readStringList(offsets[8]) ?? [];
  object.usedPrice = reader.readLongOrNull(offsets[9]);
  return object;
}

P _catalogItemModelDeserializeProp<P>(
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
      return (reader.readLongOrNull(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readLongOrNull(offset)) as P;
    case 6:
      return (reader.readStringOrNull(offset)) as P;
    case 7:
      return (_CatalogItemModelsourceTypeValueEnumMap[reader.readStringOrNull(
                offset,
              )] ??
              SourceType.manual)
          as P;
    case 8:
      return (reader.readStringList(offset) ?? []) as P;
    case 9:
      return (reader.readLongOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _CatalogItemModelsourceTypeEnumValueMap = {
  r'manual': r'manual',
  r'apiBricklink': r'apiBricklink',
};
const _CatalogItemModelsourceTypeValueEnumMap = {
  r'manual': SourceType.manual,
  r'apiBricklink': SourceType.apiBricklink,
};

Id _catalogItemModelGetId(CatalogItemModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _catalogItemModelGetLinks(CatalogItemModel object) {
  return [object.consistsOf, object.partOf, object.inventoryInstances];
}

void _catalogItemModelAttach(
  IsarCollection<dynamic> col,
  Id id,
  CatalogItemModel object,
) {
  object.id = id;
  object.consistsOf.attach(
    col,
    col.isar.collection<CatalogCompositionModel>(),
    r'consistsOf',
    id,
  );
  object.partOf.attach(
    col,
    col.isar.collection<CatalogCompositionModel>(),
    r'partOf',
    id,
  );
  object.inventoryInstances.attach(
    col,
    col.isar.collection<InventoryItemModel>(),
    r'inventoryInstances',
    id,
  );
}

extension CatalogItemModelQueryWhereSort
    on QueryBuilder<CatalogItemModel, CatalogItemModel, QWhere> {
  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension CatalogItemModelQueryWhere
    on QueryBuilder<CatalogItemModel, CatalogItemModel, QWhereClause> {
  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterWhereClause> idEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterWhereClause>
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

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterWhereClause>
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterWhereClause> idBetween(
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

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterWhereClause>
  itemCodeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'itemCode', value: [null]),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterWhereClause>
  itemCodeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'itemCode',
          lower: [null],
          includeLower: false,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterWhereClause>
  itemCodeEqualTo(String? itemCode) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'itemCode', value: [itemCode]),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterWhereClause>
  itemCodeNotEqualTo(String? itemCode) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'itemCode',
                lower: [],
                upper: [itemCode],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'itemCode',
                lower: [itemCode],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'itemCode',
                lower: [itemCode],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'itemCode',
                lower: [],
                upper: [itemCode],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension CatalogItemModelQueryFilter
    on QueryBuilder<CatalogItemModel, CatalogItemModel, QFilterCondition> {
  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  apiQueryIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'apiQuery'),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  apiQueryIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'apiQuery'),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  apiQueryEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'apiQuery',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  apiQueryGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'apiQuery',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  apiQueryLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'apiQuery',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  apiQueryBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'apiQuery',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  apiQueryStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'apiQuery',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  apiQueryEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'apiQuery',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  apiQueryContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'apiQuery',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  apiQueryMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'apiQuery',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  apiQueryIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'apiQuery', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  apiQueryIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'apiQuery', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  defaultPurchasePriceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'defaultPurchasePrice'),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  defaultPurchasePriceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'defaultPurchasePrice'),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  defaultPurchasePriceEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'defaultPurchasePrice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  defaultPurchasePriceGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'defaultPurchasePrice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  defaultPurchasePriceLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'defaultPurchasePrice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  defaultPurchasePriceBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'defaultPurchasePrice',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  defaultSellPriceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'defaultSellPrice'),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  defaultSellPriceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'defaultSellPrice'),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  defaultSellPriceEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'defaultSellPrice', value: value),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  defaultSellPriceGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'defaultSellPrice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  defaultSellPriceLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'defaultSellPrice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  defaultSellPriceBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'defaultSellPrice',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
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

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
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

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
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

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  itemCodeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'itemCode'),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  itemCodeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'itemCode'),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  itemCodeEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'itemCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  itemCodeGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'itemCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  itemCodeLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'itemCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  itemCodeBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'itemCode',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  itemCodeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'itemCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  itemCodeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'itemCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  itemCodeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'itemCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  itemCodeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'itemCode',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  itemCodeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'itemCode', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  itemCodeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'itemCode', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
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

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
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

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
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

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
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

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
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

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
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

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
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

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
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

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'name', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'name', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  newPriceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'newPrice'),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  newPriceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'newPrice'),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  newPriceEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'newPrice', value: value),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  newPriceGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'newPrice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  newPriceLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'newPrice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  newPriceBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'newPrice',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  photoUrlIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'photoUrl'),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  photoUrlIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'photoUrl'),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  photoUrlEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'photoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  photoUrlGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'photoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  photoUrlLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'photoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  photoUrlBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'photoUrl',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  photoUrlStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'photoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  photoUrlEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'photoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  photoUrlContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'photoUrl',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  photoUrlMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'photoUrl',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  photoUrlIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'photoUrl', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  photoUrlIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'photoUrl', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  sourceTypeEqualTo(SourceType value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'sourceType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  sourceTypeGreaterThan(
    SourceType value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'sourceType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  sourceTypeLessThan(
    SourceType value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'sourceType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  sourceTypeBetween(
    SourceType lower,
    SourceType upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'sourceType',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  sourceTypeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'sourceType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  sourceTypeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'sourceType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  sourceTypeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'sourceType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  sourceTypeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'sourceType',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  sourceTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'sourceType', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  sourceTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'sourceType', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  tagsElementEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'tags',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  tagsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'tags',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  tagsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'tags',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  tagsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'tags',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  tagsElementStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'tags',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  tagsElementEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'tags',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  tagsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'tags',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  tagsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'tags',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  tagsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'tags', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  tagsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'tags', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  tagsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'tags', length, true, length, true);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  tagsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'tags', 0, true, 0, true);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  tagsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'tags', 0, false, 999999, true);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  tagsLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'tags', 0, true, length, include);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  tagsLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'tags', length, include, 999999, true);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  tagsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'tags',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  usedPriceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'usedPrice'),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  usedPriceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'usedPrice'),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  usedPriceEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'usedPrice', value: value),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  usedPriceGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'usedPrice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  usedPriceLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'usedPrice',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  usedPriceBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'usedPrice',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension CatalogItemModelQueryObject
    on QueryBuilder<CatalogItemModel, CatalogItemModel, QFilterCondition> {}

extension CatalogItemModelQueryLinks
    on QueryBuilder<CatalogItemModel, CatalogItemModel, QFilterCondition> {
  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  consistsOf(FilterQuery<CatalogCompositionModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'consistsOf');
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  consistsOfLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', length, true, length, true);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  consistsOfIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', 0, true, 0, true);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  consistsOfIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', 0, false, 999999, true);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  consistsOfLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', 0, true, length, include);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  consistsOfLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', length, include, 999999, true);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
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

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  partOf(FilterQuery<CatalogCompositionModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'partOf');
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  partOfLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'partOf', length, true, length, true);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  partOfIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'partOf', 0, true, 0, true);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  partOfIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'partOf', 0, false, 999999, true);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  partOfLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'partOf', 0, true, length, include);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  partOfLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'partOf', length, include, 999999, true);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  partOfLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(
        r'partOf',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  inventoryInstances(FilterQuery<InventoryItemModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'inventoryInstances');
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  inventoryInstancesLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(
        r'inventoryInstances',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  inventoryInstancesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'inventoryInstances', 0, true, 0, true);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  inventoryInstancesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'inventoryInstances', 0, false, 999999, true);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  inventoryInstancesLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'inventoryInstances', 0, true, length, include);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  inventoryInstancesLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(
        r'inventoryInstances',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterFilterCondition>
  inventoryInstancesLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(
        r'inventoryInstances',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }
}

extension CatalogItemModelQuerySortBy
    on QueryBuilder<CatalogItemModel, CatalogItemModel, QSortBy> {
  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  sortByApiQuery() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'apiQuery', Sort.asc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  sortByApiQueryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'apiQuery', Sort.desc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  sortByDefaultPurchasePrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultPurchasePrice', Sort.asc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  sortByDefaultPurchasePriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultPurchasePrice', Sort.desc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  sortByDefaultSellPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultSellPrice', Sort.asc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  sortByDefaultSellPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultSellPrice', Sort.desc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  sortByItemCode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'itemCode', Sort.asc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  sortByItemCodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'itemCode', Sort.desc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy> sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  sortByNewPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'newPrice', Sort.asc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  sortByNewPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'newPrice', Sort.desc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  sortByPhotoUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'photoUrl', Sort.asc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  sortByPhotoUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'photoUrl', Sort.desc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  sortBySourceType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceType', Sort.asc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  sortBySourceTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceType', Sort.desc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  sortByUsedPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'usedPrice', Sort.asc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  sortByUsedPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'usedPrice', Sort.desc);
    });
  }
}

extension CatalogItemModelQuerySortThenBy
    on QueryBuilder<CatalogItemModel, CatalogItemModel, QSortThenBy> {
  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  thenByApiQuery() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'apiQuery', Sort.asc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  thenByApiQueryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'apiQuery', Sort.desc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  thenByDefaultPurchasePrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultPurchasePrice', Sort.asc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  thenByDefaultPurchasePriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultPurchasePrice', Sort.desc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  thenByDefaultSellPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultSellPrice', Sort.asc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  thenByDefaultSellPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultSellPrice', Sort.desc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  thenByItemCode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'itemCode', Sort.asc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  thenByItemCodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'itemCode', Sort.desc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy> thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  thenByNewPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'newPrice', Sort.asc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  thenByNewPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'newPrice', Sort.desc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  thenByPhotoUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'photoUrl', Sort.asc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  thenByPhotoUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'photoUrl', Sort.desc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  thenBySourceType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceType', Sort.asc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  thenBySourceTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceType', Sort.desc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  thenByUsedPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'usedPrice', Sort.asc);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QAfterSortBy>
  thenByUsedPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'usedPrice', Sort.desc);
    });
  }
}

extension CatalogItemModelQueryWhereDistinct
    on QueryBuilder<CatalogItemModel, CatalogItemModel, QDistinct> {
  QueryBuilder<CatalogItemModel, CatalogItemModel, QDistinct>
  distinctByApiQuery({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'apiQuery', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QDistinct>
  distinctByDefaultPurchasePrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'defaultPurchasePrice');
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QDistinct>
  distinctByDefaultSellPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'defaultSellPrice');
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QDistinct>
  distinctByItemCode({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'itemCode', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QDistinct> distinctByName({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'name', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QDistinct>
  distinctByNewPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'newPrice');
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QDistinct>
  distinctByPhotoUrl({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'photoUrl', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QDistinct>
  distinctBySourceType({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sourceType', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QDistinct> distinctByTags() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tags');
    });
  }

  QueryBuilder<CatalogItemModel, CatalogItemModel, QDistinct>
  distinctByUsedPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'usedPrice');
    });
  }
}

extension CatalogItemModelQueryProperty
    on QueryBuilder<CatalogItemModel, CatalogItemModel, QQueryProperty> {
  QueryBuilder<CatalogItemModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<CatalogItemModel, String?, QQueryOperations> apiQueryProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'apiQuery');
    });
  }

  QueryBuilder<CatalogItemModel, int?, QQueryOperations>
  defaultPurchasePriceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'defaultPurchasePrice');
    });
  }

  QueryBuilder<CatalogItemModel, int?, QQueryOperations>
  defaultSellPriceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'defaultSellPrice');
    });
  }

  QueryBuilder<CatalogItemModel, String?, QQueryOperations> itemCodeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'itemCode');
    });
  }

  QueryBuilder<CatalogItemModel, String, QQueryOperations> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'name');
    });
  }

  QueryBuilder<CatalogItemModel, int?, QQueryOperations> newPriceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'newPrice');
    });
  }

  QueryBuilder<CatalogItemModel, String?, QQueryOperations> photoUrlProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'photoUrl');
    });
  }

  QueryBuilder<CatalogItemModel, SourceType, QQueryOperations>
  sourceTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sourceType');
    });
  }

  QueryBuilder<CatalogItemModel, List<String>, QQueryOperations>
  tagsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tags');
    });
  }

  QueryBuilder<CatalogItemModel, int?, QQueryOperations> usedPriceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'usedPrice');
    });
  }
}
