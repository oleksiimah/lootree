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
      enumMap: _InventoryItemModelstatusEnumValueMap,
    ),
  },

  estimateSize: _inventoryItemModelEstimateSize,
  serialize: _inventoryItemModelSerialize,
  deserialize: _inventoryItemModelDeserialize,
  deserializeProp: _inventoryItemModelDeserializeProp,
  idName: r'id',
  indexes: {},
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
    final value = object.conditionNotes;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.status.name.length * 3;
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
  writer.writeString(offsets[2], object.conditionNotes);
  writer.writeBool(offsets[3], object.isComplete);
  writer.writeLong(offsets[4], object.quantity);
  writer.writeString(offsets[5], object.status.name);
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
  object.conditionNotes = reader.readStringOrNull(offsets[2]);
  object.id = id;
  object.isComplete = reader.readBool(offsets[3]);
  object.quantity = reader.readLong(offsets[4]);
  object.status =
      _InventoryItemModelstatusValueEnumMap[reader.readStringOrNull(
        offsets[5],
      )] ??
      LifecycleStatus.inTransit;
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
      return (reader.readStringOrNull(offset)) as P;
    case 3:
      return (reader.readBool(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (_InventoryItemModelstatusValueEnumMap[reader.readStringOrNull(
                offset,
              )] ??
              LifecycleStatus.inTransit)
          as P;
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

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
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

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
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

  QueryBuilder<InventoryItemModel, InventoryItemModel, QAfterFilterCondition>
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
  distinctByConditionNotes({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'conditionNotes',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<InventoryItemModel, InventoryItemModel, QDistinct>
  distinctByIsComplete() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isComplete');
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

  QueryBuilder<InventoryItemModel, String?, QQueryOperations>
  conditionNotesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'conditionNotes');
    });
  }

  QueryBuilder<InventoryItemModel, bool, QQueryOperations>
  isCompleteProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isComplete');
    });
  }

  QueryBuilder<InventoryItemModel, int, QQueryOperations> quantityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'quantity');
    });
  }

  QueryBuilder<InventoryItemModel, LifecycleStatus, QQueryOperations>
  statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }
}
