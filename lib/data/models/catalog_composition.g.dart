// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_composition.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCatalogCompositionCollection on Isar {
  IsarCollection<CatalogComposition> get catalogCompositions =>
      this.collection();
}

const CatalogCompositionSchema = CollectionSchema(
  name: r'CatalogComposition',
  id: 5334708146127871237,
  properties: {
    r'quantity': PropertySchema(id: 0, name: r'quantity', type: IsarType.long),
  },

  estimateSize: _catalogCompositionEstimateSize,
  serialize: _catalogCompositionSerialize,
  deserialize: _catalogCompositionDeserialize,
  deserializeProp: _catalogCompositionDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {
    r'parent': LinkSchema(
      id: -5005344547159412961,
      name: r'parent',
      target: r'CatalogItem',
      single: true,
    ),
    r'child': LinkSchema(
      id: -6884521743167986641,
      name: r'child',
      target: r'CatalogItem',
      single: true,
    ),
  },
  embeddedSchemas: {},

  getId: _catalogCompositionGetId,
  getLinks: _catalogCompositionGetLinks,
  attach: _catalogCompositionAttach,
  version: '3.3.2',
);

int _catalogCompositionEstimateSize(
  CatalogComposition object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _catalogCompositionSerialize(
  CatalogComposition object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.quantity);
}

CatalogComposition _catalogCompositionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CatalogComposition();
  object.id = id;
  object.quantity = reader.readLong(offsets[0]);
  return object;
}

P _catalogCompositionDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _catalogCompositionGetId(CatalogComposition object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _catalogCompositionGetLinks(
  CatalogComposition object,
) {
  return [object.parent, object.child];
}

void _catalogCompositionAttach(
  IsarCollection<dynamic> col,
  Id id,
  CatalogComposition object,
) {
  object.id = id;
  object.parent.attach(col, col.isar.collection<CatalogItem>(), r'parent', id);
  object.child.attach(col, col.isar.collection<CatalogItem>(), r'child', id);
}

extension CatalogCompositionQueryWhereSort
    on QueryBuilder<CatalogComposition, CatalogComposition, QWhere> {
  QueryBuilder<CatalogComposition, CatalogComposition, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension CatalogCompositionQueryWhere
    on QueryBuilder<CatalogComposition, CatalogComposition, QWhereClause> {
  QueryBuilder<CatalogComposition, CatalogComposition, QAfterWhereClause>
  idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<CatalogComposition, CatalogComposition, QAfterWhereClause>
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

  QueryBuilder<CatalogComposition, CatalogComposition, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<CatalogComposition, CatalogComposition, QAfterWhereClause>
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<CatalogComposition, CatalogComposition, QAfterWhereClause>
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

extension CatalogCompositionQueryFilter
    on QueryBuilder<CatalogComposition, CatalogComposition, QFilterCondition> {
  QueryBuilder<CatalogComposition, CatalogComposition, QAfterFilterCondition>
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<CatalogComposition, CatalogComposition, QAfterFilterCondition>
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

  QueryBuilder<CatalogComposition, CatalogComposition, QAfterFilterCondition>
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

  QueryBuilder<CatalogComposition, CatalogComposition, QAfterFilterCondition>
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

  QueryBuilder<CatalogComposition, CatalogComposition, QAfterFilterCondition>
  quantityEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'quantity', value: value),
      );
    });
  }

  QueryBuilder<CatalogComposition, CatalogComposition, QAfterFilterCondition>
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

  QueryBuilder<CatalogComposition, CatalogComposition, QAfterFilterCondition>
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

  QueryBuilder<CatalogComposition, CatalogComposition, QAfterFilterCondition>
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
}

extension CatalogCompositionQueryObject
    on QueryBuilder<CatalogComposition, CatalogComposition, QFilterCondition> {}

extension CatalogCompositionQueryLinks
    on QueryBuilder<CatalogComposition, CatalogComposition, QFilterCondition> {
  QueryBuilder<CatalogComposition, CatalogComposition, QAfterFilterCondition>
  parent(FilterQuery<CatalogItem> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'parent');
    });
  }

  QueryBuilder<CatalogComposition, CatalogComposition, QAfterFilterCondition>
  parentIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'parent', 0, true, 0, true);
    });
  }

  QueryBuilder<CatalogComposition, CatalogComposition, QAfterFilterCondition>
  child(FilterQuery<CatalogItem> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'child');
    });
  }

  QueryBuilder<CatalogComposition, CatalogComposition, QAfterFilterCondition>
  childIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'child', 0, true, 0, true);
    });
  }
}

extension CatalogCompositionQuerySortBy
    on QueryBuilder<CatalogComposition, CatalogComposition, QSortBy> {
  QueryBuilder<CatalogComposition, CatalogComposition, QAfterSortBy>
  sortByQuantity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quantity', Sort.asc);
    });
  }

  QueryBuilder<CatalogComposition, CatalogComposition, QAfterSortBy>
  sortByQuantityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quantity', Sort.desc);
    });
  }
}

extension CatalogCompositionQuerySortThenBy
    on QueryBuilder<CatalogComposition, CatalogComposition, QSortThenBy> {
  QueryBuilder<CatalogComposition, CatalogComposition, QAfterSortBy>
  thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<CatalogComposition, CatalogComposition, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<CatalogComposition, CatalogComposition, QAfterSortBy>
  thenByQuantity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quantity', Sort.asc);
    });
  }

  QueryBuilder<CatalogComposition, CatalogComposition, QAfterSortBy>
  thenByQuantityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quantity', Sort.desc);
    });
  }
}

extension CatalogCompositionQueryWhereDistinct
    on QueryBuilder<CatalogComposition, CatalogComposition, QDistinct> {
  QueryBuilder<CatalogComposition, CatalogComposition, QDistinct>
  distinctByQuantity() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'quantity');
    });
  }
}

extension CatalogCompositionQueryProperty
    on QueryBuilder<CatalogComposition, CatalogComposition, QQueryProperty> {
  QueryBuilder<CatalogComposition, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<CatalogComposition, int, QQueryOperations> quantityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'quantity');
    });
  }
}
