// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_composition_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCatalogCompositionModelCollection on Isar {
  IsarCollection<CatalogCompositionModel> get catalogCompositionModels =>
      this.collection();
}

const CatalogCompositionModelSchema = CollectionSchema(
  name: r'CatalogCompositionModel',
  id: 6174420364258668473,
  properties: {
    r'childId': PropertySchema(id: 0, name: r'childId', type: IsarType.long),
    r'parentId': PropertySchema(id: 1, name: r'parentId', type: IsarType.long),
    r'quantity': PropertySchema(id: 2, name: r'quantity', type: IsarType.long),
  },

  estimateSize: _catalogCompositionModelEstimateSize,
  serialize: _catalogCompositionModelSerialize,
  deserialize: _catalogCompositionModelDeserialize,
  deserializeProp: _catalogCompositionModelDeserializeProp,
  idName: r'id',
  indexes: {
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
    r'childId': IndexSchema(
      id: -5533418659857701897,
      name: r'childId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'childId',
          type: IndexType.value,
          caseSensitive: false,
        ),
      ],
    ),
  },
  links: {
    r'parent': LinkSchema(
      id: -1581395804681216332,
      name: r'parent',
      target: r'CatalogItemModel',
      single: true,
    ),
    r'child': LinkSchema(
      id: 8943236838918162895,
      name: r'child',
      target: r'CatalogItemModel',
      single: true,
    ),
  },
  embeddedSchemas: {},

  getId: _catalogCompositionModelGetId,
  getLinks: _catalogCompositionModelGetLinks,
  attach: _catalogCompositionModelAttach,
  version: '3.3.2',
);

int _catalogCompositionModelEstimateSize(
  CatalogCompositionModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _catalogCompositionModelSerialize(
  CatalogCompositionModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.childId);
  writer.writeLong(offsets[1], object.parentId);
  writer.writeLong(offsets[2], object.quantity);
}

CatalogCompositionModel _catalogCompositionModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CatalogCompositionModel();
  object.childId = reader.readLong(offsets[0]);
  object.id = id;
  object.parentId = reader.readLong(offsets[1]);
  object.quantity = reader.readLong(offsets[2]);
  return object;
}

P _catalogCompositionModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _catalogCompositionModelGetId(CatalogCompositionModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _catalogCompositionModelGetLinks(
  CatalogCompositionModel object,
) {
  return [object.parent, object.child];
}

void _catalogCompositionModelAttach(
  IsarCollection<dynamic> col,
  Id id,
  CatalogCompositionModel object,
) {
  object.id = id;
  object.parent.attach(
    col,
    col.isar.collection<CatalogItemModel>(),
    r'parent',
    id,
  );
  object.child.attach(
    col,
    col.isar.collection<CatalogItemModel>(),
    r'child',
    id,
  );
}

extension CatalogCompositionModelQueryWhereSort
    on QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QWhere> {
  QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QAfterWhere>
  anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QAfterWhere>
  anyParentId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'parentId'),
      );
    });
  }

  QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QAfterWhere>
  anyChildId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'childId'),
      );
    });
  }
}

extension CatalogCompositionModelQueryWhere
    on
        QueryBuilder<
          CatalogCompositionModel,
          CatalogCompositionModel,
          QWhereClause
        > {
  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterWhereClause
  >
  idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterWhereClause
  >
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

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterWhereClause
  >
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterWhereClause
  >
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterWhereClause
  >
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

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterWhereClause
  >
  parentIdEqualTo(int parentId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'parentId', value: [parentId]),
      );
    });
  }

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterWhereClause
  >
  parentIdNotEqualTo(int parentId) {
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

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterWhereClause
  >
  parentIdGreaterThan(int parentId, {bool include = false}) {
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

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterWhereClause
  >
  parentIdLessThan(int parentId, {bool include = false}) {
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

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterWhereClause
  >
  parentIdBetween(
    int lowerParentId,
    int upperParentId, {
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

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterWhereClause
  >
  childIdEqualTo(int childId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'childId', value: [childId]),
      );
    });
  }

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterWhereClause
  >
  childIdNotEqualTo(int childId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'childId',
                lower: [],
                upper: [childId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'childId',
                lower: [childId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'childId',
                lower: [childId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'childId',
                lower: [],
                upper: [childId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterWhereClause
  >
  childIdGreaterThan(int childId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'childId',
          lower: [childId],
          includeLower: include,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterWhereClause
  >
  childIdLessThan(int childId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'childId',
          lower: [],
          upper: [childId],
          includeUpper: include,
        ),
      );
    });
  }

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterWhereClause
  >
  childIdBetween(
    int lowerChildId,
    int upperChildId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'childId',
          lower: [lowerChildId],
          includeLower: includeLower,
          upper: [upperChildId],
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension CatalogCompositionModelQueryFilter
    on
        QueryBuilder<
          CatalogCompositionModel,
          CatalogCompositionModel,
          QFilterCondition
        > {
  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterFilterCondition
  >
  childIdEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'childId', value: value),
      );
    });
  }

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterFilterCondition
  >
  childIdGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'childId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterFilterCondition
  >
  childIdLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'childId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterFilterCondition
  >
  childIdBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'childId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterFilterCondition
  >
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterFilterCondition
  >
  parentIdEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'parentId', value: value),
      );
    });
  }

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterFilterCondition
  >
  parentIdGreaterThan(int value, {bool include = false}) {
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

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterFilterCondition
  >
  parentIdLessThan(int value, {bool include = false}) {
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

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterFilterCondition
  >
  parentIdBetween(
    int lower,
    int upper, {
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

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterFilterCondition
  >
  quantityEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'quantity', value: value),
      );
    });
  }

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterFilterCondition
  >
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

extension CatalogCompositionModelQueryObject
    on
        QueryBuilder<
          CatalogCompositionModel,
          CatalogCompositionModel,
          QFilterCondition
        > {}

extension CatalogCompositionModelQueryLinks
    on
        QueryBuilder<
          CatalogCompositionModel,
          CatalogCompositionModel,
          QFilterCondition
        > {
  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterFilterCondition
  >
  parent(FilterQuery<CatalogItemModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'parent');
    });
  }

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterFilterCondition
  >
  parentIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'parent', 0, true, 0, true);
    });
  }

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterFilterCondition
  >
  child(FilterQuery<CatalogItemModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'child');
    });
  }

  QueryBuilder<
    CatalogCompositionModel,
    CatalogCompositionModel,
    QAfterFilterCondition
  >
  childIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'child', 0, true, 0, true);
    });
  }
}

extension CatalogCompositionModelQuerySortBy
    on QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QSortBy> {
  QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QAfterSortBy>
  sortByChildId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'childId', Sort.asc);
    });
  }

  QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QAfterSortBy>
  sortByChildIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'childId', Sort.desc);
    });
  }

  QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QAfterSortBy>
  sortByParentId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'parentId', Sort.asc);
    });
  }

  QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QAfterSortBy>
  sortByParentIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'parentId', Sort.desc);
    });
  }

  QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QAfterSortBy>
  sortByQuantity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quantity', Sort.asc);
    });
  }

  QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QAfterSortBy>
  sortByQuantityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quantity', Sort.desc);
    });
  }
}

extension CatalogCompositionModelQuerySortThenBy
    on
        QueryBuilder<
          CatalogCompositionModel,
          CatalogCompositionModel,
          QSortThenBy
        > {
  QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QAfterSortBy>
  thenByChildId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'childId', Sort.asc);
    });
  }

  QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QAfterSortBy>
  thenByChildIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'childId', Sort.desc);
    });
  }

  QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QAfterSortBy>
  thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QAfterSortBy>
  thenByParentId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'parentId', Sort.asc);
    });
  }

  QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QAfterSortBy>
  thenByParentIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'parentId', Sort.desc);
    });
  }

  QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QAfterSortBy>
  thenByQuantity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quantity', Sort.asc);
    });
  }

  QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QAfterSortBy>
  thenByQuantityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quantity', Sort.desc);
    });
  }
}

extension CatalogCompositionModelQueryWhereDistinct
    on
        QueryBuilder<
          CatalogCompositionModel,
          CatalogCompositionModel,
          QDistinct
        > {
  QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QDistinct>
  distinctByChildId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'childId');
    });
  }

  QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QDistinct>
  distinctByParentId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'parentId');
    });
  }

  QueryBuilder<CatalogCompositionModel, CatalogCompositionModel, QDistinct>
  distinctByQuantity() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'quantity');
    });
  }
}

extension CatalogCompositionModelQueryProperty
    on
        QueryBuilder<
          CatalogCompositionModel,
          CatalogCompositionModel,
          QQueryProperty
        > {
  QueryBuilder<CatalogCompositionModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<CatalogCompositionModel, int, QQueryOperations>
  childIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'childId');
    });
  }

  QueryBuilder<CatalogCompositionModel, int, QQueryOperations>
  parentIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'parentId');
    });
  }

  QueryBuilder<CatalogCompositionModel, int, QQueryOperations>
  quantityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'quantity');
    });
  }
}
