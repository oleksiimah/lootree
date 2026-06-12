import 'package:equatable/equatable.dart';
import '../../../../domain/entities/catalog_composition.dart';
import '../../../../domain/repositories/catalog_repository.dart';

enum CatalogCompositionListStatus { initial, loading, success, failure }

class CatalogCompositionListState extends Equatable {
  final CatalogCompositionListStatus status;
  final List<CatalogComposition> compositions;
  final bool hasReachedMax;
  final String? errorMessage;

  final CatalogFilter filter;
  final CatalogSort sort;

  const CatalogCompositionListState({
    this.status = CatalogCompositionListStatus.initial,
    this.compositions = const <CatalogComposition>[],
    this.hasReachedMax = false,
    this.errorMessage,
    this.filter = const CatalogFilter(isArchived: false),
    this.sort = const CatalogSort(
      field: CatalogSortField.createdAt,
      direction: SortDirection.descending,
    ),
  });

  bool get isEmpty =>
      status == CatalogCompositionListStatus.success && compositions.isEmpty;

  CatalogCompositionListState copyWith({
    CatalogCompositionListStatus? status,
    List<CatalogComposition>? compositions,
    bool? hasReachedMax,
    String? errorMessage,
    bool clearErrorMessage = false,
    CatalogFilter? filter,
    CatalogSort? sort,
  }) {
    return CatalogCompositionListState(
      status: status ?? this.status,
      compositions: compositions ?? this.compositions,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      errorMessage: clearErrorMessage
          ? null
          : (errorMessage ?? this.errorMessage),
      filter: filter ?? this.filter,
      sort: sort ?? this.sort,
    );
  }

  @override
  List<Object?> get props => [
    status,
    compositions,
    hasReachedMax,
    errorMessage,
    filter,
    sort,
  ];
}
