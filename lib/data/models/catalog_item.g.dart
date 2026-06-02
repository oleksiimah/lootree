// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_item.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCatalogItemCollection on Isar {
  IsarCollection<CatalogItem> get catalogItems => this.collection();
}

const CatalogItemSchema = CollectionSchema(
  name: r'CatalogItem',
  id: 7586471786704941128,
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
      enumMap: _CatalogItemsourceTypeEnumValueMap,
    ),
    r'tags': PropertySchema(id: 8, name: r'tags', type: IsarType.stringList),
    r'usedPrice': PropertySchema(
      id: 9,
      name: r'usedPrice',
      type: IsarType.long,
    ),
  },

  estimateSize: _catalogItemEstimateSize,
  serialize: _catalogItemSerialize,
  deserialize: _catalogItemDeserialize,
  deserializeProp: _catalogItemDeserializeProp,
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
      id: 6969963416605523354,
      name: r'consistsOf',
      target: r'CatalogComposition',
      single: false,
      linkName: r'parent',
    ),
    r'partOf': LinkSchema(
      id: 1571895446036937191,
      name: r'partOf',
      target: r'CatalogComposition',
      single: false,
      linkName: r'child',
    ),
    r'inventoryInstances': LinkSchema(
      id: 5980812635808745320,
      name: r'inventoryInstances',
      target: r'InventoryItem',
      single: false,
      linkName: r'catalogRef',
    ),
  },
  embeddedSchemas: {},

  getId: _catalogItemGetId,
  getLinks: _catalogItemGetLinks,
  attach: _catalogItemAttach,
  version: '3.3.2',
);

int _catalogItemEstimateSize(
  CatalogItem object,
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

void _catalogItemSerialize(
  CatalogItem object,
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

CatalogItem _catalogItemDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CatalogItem();
  object.apiQuery = reader.readStringOrNull(offsets[0]);
  object.defaultPurchasePrice = reader.readLongOrNull(offsets[1]);
  object.defaultSellPrice = reader.readLongOrNull(offsets[2]);
  object.id = id;
  object.itemCode = reader.readStringOrNull(offsets[3]);
  object.name = reader.readString(offsets[4]);
  object.newPrice = reader.readLongOrNull(offsets[5]);
  object.photoUrl = reader.readStringOrNull(offsets[6]);
  object.sourceType =
      _CatalogItemsourceTypeValueEnumMap[reader.readStringOrNull(offsets[7])] ??
      SourceType.manual;
  object.tags = reader.readStringList(offsets[8]) ?? [];
  object.usedPrice = reader.readLongOrNull(offsets[9]);
  return object;
}

P _catalogItemDeserializeProp<P>(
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
      return (_CatalogItemsourceTypeValueEnumMap[reader.readStringOrNull(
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

const _CatalogItemsourceTypeEnumValueMap = {
  r'manual': r'manual',
  r'apiBricklink': r'apiBricklink',
};
const _CatalogItemsourceTypeValueEnumMap = {
  r'manual': SourceType.manual,
  r'apiBricklink': SourceType.apiBricklink,
};

Id _catalogItemGetId(CatalogItem object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _catalogItemGetLinks(CatalogItem object) {
  return [object.consistsOf, object.partOf, object.inventoryInstances];
}

void _catalogItemAttach(
  IsarCollection<dynamic> col,
  Id id,
  CatalogItem object,
) {
  object.id = id;
  object.consistsOf.attach(
    col,
    col.isar.collection<CatalogComposition>(),
    r'consistsOf',
    id,
  );
  object.partOf.attach(
    col,
    col.isar.collection<CatalogComposition>(),
    r'partOf',
    id,
  );
  object.inventoryInstances.attach(
    col,
    col.isar.collection<InventoryItem>(),
    r'inventoryInstances',
    id,
  );
}

extension CatalogItemQueryWhereSort
    on QueryBuilder<CatalogItem, CatalogItem, QWhere> {
  QueryBuilder<CatalogItem, CatalogItem, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension CatalogItemQueryWhere
    on QueryBuilder<CatalogItem, CatalogItem, QWhereClause> {
  QueryBuilder<CatalogItem, CatalogItem, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterWhereClause> idBetween(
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterWhereClause> itemCodeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'itemCode', value: [null]),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterWhereClause>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterWhereClause> itemCodeEqualTo(
    String? itemCode,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'itemCode', value: [itemCode]),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterWhereClause> itemCodeNotEqualTo(
    String? itemCode,
  ) {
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

extension CatalogItemQueryFilter
    on QueryBuilder<CatalogItem, CatalogItem, QFilterCondition> {
  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  apiQueryIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'apiQuery'),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  apiQueryIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'apiQuery'),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> apiQueryEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> apiQueryBetween(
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> apiQueryMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  apiQueryIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'apiQuery', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  apiQueryIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'apiQuery', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  defaultPurchasePriceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'defaultPurchasePrice'),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  defaultPurchasePriceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'defaultPurchasePrice'),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  defaultSellPriceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'defaultSellPrice'),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  defaultSellPriceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'defaultSellPrice'),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  defaultSellPriceEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'defaultSellPrice', value: value),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> idBetween(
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  itemCodeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'itemCode'),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  itemCodeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'itemCode'),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> itemCodeEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> itemCodeBetween(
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> itemCodeMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  itemCodeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'itemCode', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  itemCodeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'itemCode', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> nameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> nameGreaterThan(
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> nameLessThan(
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> nameBetween(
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> nameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> nameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> nameContains(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> nameMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'name', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'name', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  newPriceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'newPrice'),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  newPriceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'newPrice'),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> newPriceEqualTo(
    int? value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'newPrice', value: value),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> newPriceBetween(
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  photoUrlIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'photoUrl'),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  photoUrlIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'photoUrl'),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> photoUrlEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> photoUrlBetween(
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> photoUrlMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  photoUrlIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'photoUrl', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  photoUrlIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'photoUrl', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  sourceTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'sourceType', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  sourceTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'sourceType', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  tagsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'tags', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  tagsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'tags', value: ''),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  tagsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'tags', length, true, length, true);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> tagsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'tags', 0, true, 0, true);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  tagsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'tags', 0, false, 999999, true);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  tagsLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'tags', 0, true, length, include);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  tagsLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'tags', length, include, 999999, true);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  usedPriceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'usedPrice'),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  usedPriceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'usedPrice'),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  usedPriceEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'usedPrice', value: value),
      );
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

extension CatalogItemQueryObject
    on QueryBuilder<CatalogItem, CatalogItem, QFilterCondition> {}

extension CatalogItemQueryLinks
    on QueryBuilder<CatalogItem, CatalogItem, QFilterCondition> {
  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> consistsOf(
    FilterQuery<CatalogComposition> q,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'consistsOf');
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  consistsOfLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', length, true, length, true);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  consistsOfIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', 0, true, 0, true);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  consistsOfIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', 0, false, 999999, true);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  consistsOfLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', 0, true, length, include);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  consistsOfLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', length, include, 999999, true);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition> partOf(
    FilterQuery<CatalogComposition> q,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'partOf');
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  partOfLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'partOf', length, true, length, true);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  partOfIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'partOf', 0, true, 0, true);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  partOfIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'partOf', 0, false, 999999, true);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  partOfLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'partOf', 0, true, length, include);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  partOfLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'partOf', length, include, 999999, true);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  inventoryInstances(FilterQuery<InventoryItem> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'inventoryInstances');
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  inventoryInstancesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'inventoryInstances', 0, true, 0, true);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  inventoryInstancesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'inventoryInstances', 0, false, 999999, true);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
  inventoryInstancesLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'inventoryInstances', 0, true, length, include);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CatalogItem, CatalogItem, QAfterFilterCondition>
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

extension CatalogItemQuerySortBy
    on QueryBuilder<CatalogItem, CatalogItem, QSortBy> {
  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> sortByApiQuery() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'apiQuery', Sort.asc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> sortByApiQueryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'apiQuery', Sort.desc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy>
  sortByDefaultPurchasePrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultPurchasePrice', Sort.asc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy>
  sortByDefaultPurchasePriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultPurchasePrice', Sort.desc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy>
  sortByDefaultSellPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultSellPrice', Sort.asc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy>
  sortByDefaultSellPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultSellPrice', Sort.desc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> sortByItemCode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'itemCode', Sort.asc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> sortByItemCodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'itemCode', Sort.desc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> sortByNewPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'newPrice', Sort.asc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> sortByNewPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'newPrice', Sort.desc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> sortByPhotoUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'photoUrl', Sort.asc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> sortByPhotoUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'photoUrl', Sort.desc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> sortBySourceType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceType', Sort.asc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> sortBySourceTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceType', Sort.desc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> sortByUsedPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'usedPrice', Sort.asc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> sortByUsedPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'usedPrice', Sort.desc);
    });
  }
}

extension CatalogItemQuerySortThenBy
    on QueryBuilder<CatalogItem, CatalogItem, QSortThenBy> {
  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> thenByApiQuery() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'apiQuery', Sort.asc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> thenByApiQueryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'apiQuery', Sort.desc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy>
  thenByDefaultPurchasePrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultPurchasePrice', Sort.asc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy>
  thenByDefaultPurchasePriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultPurchasePrice', Sort.desc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy>
  thenByDefaultSellPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultSellPrice', Sort.asc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy>
  thenByDefaultSellPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultSellPrice', Sort.desc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> thenByItemCode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'itemCode', Sort.asc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> thenByItemCodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'itemCode', Sort.desc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> thenByNewPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'newPrice', Sort.asc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> thenByNewPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'newPrice', Sort.desc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> thenByPhotoUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'photoUrl', Sort.asc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> thenByPhotoUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'photoUrl', Sort.desc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> thenBySourceType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceType', Sort.asc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> thenBySourceTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceType', Sort.desc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> thenByUsedPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'usedPrice', Sort.asc);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QAfterSortBy> thenByUsedPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'usedPrice', Sort.desc);
    });
  }
}

extension CatalogItemQueryWhereDistinct
    on QueryBuilder<CatalogItem, CatalogItem, QDistinct> {
  QueryBuilder<CatalogItem, CatalogItem, QDistinct> distinctByApiQuery({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'apiQuery', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QDistinct>
  distinctByDefaultPurchasePrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'defaultPurchasePrice');
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QDistinct>
  distinctByDefaultSellPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'defaultSellPrice');
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QDistinct> distinctByItemCode({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'itemCode', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QDistinct> distinctByName({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'name', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QDistinct> distinctByNewPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'newPrice');
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QDistinct> distinctByPhotoUrl({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'photoUrl', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QDistinct> distinctBySourceType({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sourceType', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QDistinct> distinctByTags() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tags');
    });
  }

  QueryBuilder<CatalogItem, CatalogItem, QDistinct> distinctByUsedPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'usedPrice');
    });
  }
}

extension CatalogItemQueryProperty
    on QueryBuilder<CatalogItem, CatalogItem, QQueryProperty> {
  QueryBuilder<CatalogItem, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<CatalogItem, String?, QQueryOperations> apiQueryProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'apiQuery');
    });
  }

  QueryBuilder<CatalogItem, int?, QQueryOperations>
  defaultPurchasePriceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'defaultPurchasePrice');
    });
  }

  QueryBuilder<CatalogItem, int?, QQueryOperations> defaultSellPriceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'defaultSellPrice');
    });
  }

  QueryBuilder<CatalogItem, String?, QQueryOperations> itemCodeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'itemCode');
    });
  }

  QueryBuilder<CatalogItem, String, QQueryOperations> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'name');
    });
  }

  QueryBuilder<CatalogItem, int?, QQueryOperations> newPriceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'newPrice');
    });
  }

  QueryBuilder<CatalogItem, String?, QQueryOperations> photoUrlProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'photoUrl');
    });
  }

  QueryBuilder<CatalogItem, SourceType, QQueryOperations> sourceTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sourceType');
    });
  }

  QueryBuilder<CatalogItem, List<String>, QQueryOperations> tagsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tags');
    });
  }

  QueryBuilder<CatalogItem, int?, QQueryOperations> usedPriceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'usedPrice');
    });
  }
}
