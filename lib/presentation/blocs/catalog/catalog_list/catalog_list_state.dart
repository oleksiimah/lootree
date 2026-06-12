import 'package:equatable/equatable.dart';
import '../../../../domain/entities/catalog_item.dart';
import '../../../../domain/repositories/catalog_repository.dart';

/// Defines the current phase of the catalog list data lifecycle.
enum CatalogListStatus { initial, loading, success, failure }

/// Represents the unified state of the Catalog List screen.
///
/// Uses a single-class approach to retain the accumulated [items]
/// even when transitioning into [CatalogListStatus.loading] (pagination)
/// or [CatalogListStatus.failure].
class CatalogListState extends Equatable {
  final CatalogListStatus status;
  final List<CatalogItem> items;
  final bool hasReachedMax;
  final String? errorMessage;

  // Stores the current active filters and sorting
  final CatalogFilter filter;
  final CatalogSort sort;

  const CatalogListState({
    this.status = CatalogListStatus.initial,
    this.items = const <CatalogItem>[],
    this.hasReachedMax = false,
    this.errorMessage,
    this.filter = const CatalogFilter(isArchived: false),
    this.sort = const CatalogSort(
      field: CatalogSortField.createdAt,
      direction: SortDirection.descending,
    ),
  });

  /// Convenience getter for the UI to show an empty placeholder
  bool get isEmpty => status == CatalogListStatus.success && items.isEmpty;

  CatalogListState copyWith({
    CatalogListStatus? status,
    List<CatalogItem>? items,
    bool? hasReachedMax,
    String? errorMessage,
    bool clearErrorMessage = false,
    CatalogFilter? filter,
    CatalogSort? sort,
  }) {
    return CatalogListState(
      status: status ?? this.status,
      items: items ?? this.items,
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
    items,
    hasReachedMax,
    errorMessage,
    filter,
    sort,
  ];
}
