// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_item.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetInventoryItemCollection on Isar {
  IsarCollection<InventoryItem> get inventoryItems => this.collection();
}

const InventoryItemSchema = CollectionSchema(
  name: r'InventoryItem',
  id: -5800758315837643353,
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
    r'conditionNotes': PropertySchema(
      id: 2,
      name: r'conditionNotes',
      type: IsarType.string,
    ),
    r'isComplete': PropertySchema(
      id: 3,
      name: r'isComplete',
      type: IsarType.bool,
    ),
    r'quantity': PropertySchema(id: 4, name: r'quantity', type: IsarType.long),
    r'status': PropertySchema(
      id: 5,
      name: r'status',
      type: IsarType.string,
      enumMap: _InventoryItemstatusEnumValueMap,
    ),
  },

  estimateSize: _inventoryItemEstimateSize,
  serialize: _inventoryItemSerialize,
  deserialize: _inventoryItemDeserialize,
  deserializeProp: _inventoryItemDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {
    r'consistsOf': LinkSchema(
      id: -2579439175121270784,
      name: r'consistsOf',
      target: r'InventoryItem',
      single: false,
    ),
    r'partOf': LinkSchema(
      id: 3743586194635944270,
      name: r'partOf',
      target: r'InventoryItem',
      single: true,
      linkName: r'consistsOf',
    ),
    r'catalogRef': LinkSchema(
      id: -9207995498350397311,
      name: r'catalogRef',
      target: r'CatalogItem',
      single: true,
    ),
    r'collectionRef': LinkSchema(
      id: 5922761853447585613,
      name: r'collectionRef',
      target: r'CollectionNode',
      single: true,
    ),
  },
  embeddedSchemas: {},

  getId: _inventoryItemGetId,
  getLinks: _inventoryItemGetLinks,
  attach: _inventoryItemAttach,
  version: '3.3.2',
);

int _inventoryItemEstimateSize(
  InventoryItem object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.conditionNotes;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.status.name.length * 3;
  return bytesCount;
}

void _inventoryItemSerialize(
  InventoryItem object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.actualPurchasePrice);
  writer.writeLong(offsets[1], object.actualSellPrice);
  writer.writeString(offsets[2], object.conditionNotes);
  writer.writeBool(offsets[3], object.isComplete);
  writer.writeLong(offsets[4], object.quantity);
  writer.writeString(offsets[5], object.status.name);
}

InventoryItem _inventoryItemDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = InventoryItem();
  object.actualPurchasePrice = reader.readLongOrNull(offsets[0]);
  object.actualSellPrice = reader.readLongOrNull(offsets[1]);
  object.conditionNotes = reader.readStringOrNull(offsets[2]);
  object.id = id;
  object.isComplete = reader.readBool(offsets[3]);
  object.quantity = reader.readLong(offsets[4]);
  object.status =
      _InventoryItemstatusValueEnumMap[reader.readStringOrNull(offsets[5])] ??
      LifecycleStatus.inTransit;
  return object;
}

P _inventoryItemDeserializeProp<P>(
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
      return (reader.readStringOrNull(offset)) as P;
    case 3:
      return (reader.readBool(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (_InventoryItemstatusValueEnumMap[reader.readStringOrNull(
                offset,
              )] ??
              LifecycleStatus.inTransit)
          as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _InventoryItemstatusEnumValueMap = {
  r'inTransit': r'inTransit',
  r'inStock': r'inStock',
  r'forSale': r'forSale',
  r'reserved': r'reserved',
  r'sold': r'sold',
};
const _InventoryItemstatusValueEnumMap = {
  r'inTransit': LifecycleStatus.inTransit,
  r'inStock': LifecycleStatus.inStock,
  r'forSale': LifecycleStatus.forSale,
  r'reserved': LifecycleStatus.reserved,
  r'sold': LifecycleStatus.sold,
};

Id _inventoryItemGetId(InventoryItem object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _inventoryItemGetLinks(InventoryItem object) {
  return [
    object.consistsOf,
    object.partOf,
    object.catalogRef,
    object.collectionRef,
  ];
}

void _inventoryItemAttach(
  IsarCollection<dynamic> col,
  Id id,
  InventoryItem object,
) {
  object.id = id;
  object.consistsOf.attach(
    col,
    col.isar.collection<InventoryItem>(),
    r'consistsOf',
    id,
  );
  object.partOf.attach(
    col,
    col.isar.collection<InventoryItem>(),
    r'partOf',
    id,
  );
  object.catalogRef.attach(
    col,
    col.isar.collection<CatalogItem>(),
    r'catalogRef',
    id,
  );
  object.collectionRef.attach(
    col,
    col.isar.collection<CollectionNode>(),
    r'collectionRef',
    id,
  );
}

extension InventoryItemQueryWhereSort
    on QueryBuilder<InventoryItem, InventoryItem, QWhere> {
  QueryBuilder<InventoryItem, InventoryItem, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension InventoryItemQueryWhere
    on QueryBuilder<InventoryItem, InventoryItem, QWhereClause> {
  QueryBuilder<InventoryItem, InventoryItem, QAfterWhereClause> idEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterWhereClause> idBetween(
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

extension InventoryItemQueryFilter
    on QueryBuilder<InventoryItem, InventoryItem, QFilterCondition> {
  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  actualPurchasePriceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'actualPurchasePrice'),
      );
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  actualPurchasePriceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'actualPurchasePrice'),
      );
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  actualPurchasePriceEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'actualPurchasePrice', value: value),
      );
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  actualSellPriceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'actualSellPrice'),
      );
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  actualSellPriceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'actualSellPrice'),
      );
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  actualSellPriceEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'actualSellPrice', value: value),
      );
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  conditionNotesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'conditionNotes'),
      );
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  conditionNotesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'conditionNotes'),
      );
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  conditionNotesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'conditionNotes', value: ''),
      );
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  conditionNotesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'conditionNotes', value: ''),
      );
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition> idBetween(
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  isCompleteEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isComplete', value: value),
      );
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  quantityEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'quantity', value: value),
      );
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  statusEqualTo(LifecycleStatus value, {bool caseSensitive = true}) {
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  statusGreaterThan(
    LifecycleStatus value, {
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  statusLessThan(
    LifecycleStatus value, {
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  statusBetween(
    LifecycleStatus lower,
    LifecycleStatus upper, {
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  statusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'status', value: ''),
      );
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  statusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'status', value: ''),
      );
    });
  }
}

extension InventoryItemQueryObject
    on QueryBuilder<InventoryItem, InventoryItem, QFilterCondition> {}

extension InventoryItemQueryLinks
    on QueryBuilder<InventoryItem, InventoryItem, QFilterCondition> {
  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition> consistsOf(
    FilterQuery<InventoryItem> q,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'consistsOf');
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  consistsOfLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', length, true, length, true);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  consistsOfIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', 0, true, 0, true);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  consistsOfIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', 0, false, 999999, true);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  consistsOfLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', 0, true, length, include);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  consistsOfLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'consistsOf', length, include, 999999, true);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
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

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition> partOf(
    FilterQuery<InventoryItem> q,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'partOf');
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  partOfIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'partOf', 0, true, 0, true);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition> catalogRef(
    FilterQuery<CatalogItem> q,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'catalogRef');
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  catalogRefIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'catalogRef', 0, true, 0, true);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  collectionRef(FilterQuery<CollectionNode> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'collectionRef');
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterFilterCondition>
  collectionRefIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'collectionRef', 0, true, 0, true);
    });
  }
}

extension InventoryItemQuerySortBy
    on QueryBuilder<InventoryItem, InventoryItem, QSortBy> {
  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy>
  sortByActualPurchasePrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualPurchasePrice', Sort.asc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy>
  sortByActualPurchasePriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualPurchasePrice', Sort.desc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy>
  sortByActualSellPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualSellPrice', Sort.asc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy>
  sortByActualSellPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualSellPrice', Sort.desc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy>
  sortByConditionNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'conditionNotes', Sort.asc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy>
  sortByConditionNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'conditionNotes', Sort.desc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy> sortByIsComplete() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isComplete', Sort.asc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy>
  sortByIsCompleteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isComplete', Sort.desc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy> sortByQuantity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quantity', Sort.asc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy>
  sortByQuantityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quantity', Sort.desc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy> sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy> sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }
}

extension InventoryItemQuerySortThenBy
    on QueryBuilder<InventoryItem, InventoryItem, QSortThenBy> {
  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy>
  thenByActualPurchasePrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualPurchasePrice', Sort.asc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy>
  thenByActualPurchasePriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualPurchasePrice', Sort.desc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy>
  thenByActualSellPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualSellPrice', Sort.asc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy>
  thenByActualSellPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualSellPrice', Sort.desc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy>
  thenByConditionNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'conditionNotes', Sort.asc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy>
  thenByConditionNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'conditionNotes', Sort.desc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy> thenByIsComplete() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isComplete', Sort.asc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy>
  thenByIsCompleteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isComplete', Sort.desc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy> thenByQuantity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quantity', Sort.asc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy>
  thenByQuantityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quantity', Sort.desc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy> thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QAfterSortBy> thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }
}

extension InventoryItemQueryWhereDistinct
    on QueryBuilder<InventoryItem, InventoryItem, QDistinct> {
  QueryBuilder<InventoryItem, InventoryItem, QDistinct>
  distinctByActualPurchasePrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'actualPurchasePrice');
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QDistinct>
  distinctByActualSellPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'actualSellPrice');
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QDistinct>
  distinctByConditionNotes({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'conditionNotes',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QDistinct> distinctByIsComplete() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isComplete');
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QDistinct> distinctByQuantity() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'quantity');
    });
  }

  QueryBuilder<InventoryItem, InventoryItem, QDistinct> distinctByStatus({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status', caseSensitive: caseSensitive);
    });
  }
}

extension InventoryItemQueryProperty
    on QueryBuilder<InventoryItem, InventoryItem, QQueryProperty> {
  QueryBuilder<InventoryItem, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<InventoryItem, int?, QQueryOperations>
  actualPurchasePriceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'actualPurchasePrice');
    });
  }

  QueryBuilder<InventoryItem, int?, QQueryOperations>
  actualSellPriceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'actualSellPrice');
    });
  }

  QueryBuilder<InventoryItem, String?, QQueryOperations>
  conditionNotesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'conditionNotes');
    });
  }

  QueryBuilder<InventoryItem, bool, QQueryOperations> isCompleteProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isComplete');
    });
  }

  QueryBuilder<InventoryItem, int, QQueryOperations> quantityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'quantity');
    });
  }

  QueryBuilder<InventoryItem, LifecycleStatus, QQueryOperations>
  statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }
}
