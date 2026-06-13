import 'package:equatable/equatable.dart';
import '../../../../domain/entities/catalog_item.dart';
import '../../../../domain/entities/collection_node.dart';
import '../../../../domain/repositories/collection_repository.dart';

enum CollectionListStatus { initial, loading, success, failure }

class CollectionListState extends Equatable {
  final CollectionListStatus status;
  final List<CollectionNode> nodes;
  final bool hasReachedMax;
  final String? errorMessage;

  // Contextual information for nested navigation
  final CollectionNode? parentNode;
  final CatalogItem? catalogItem;

  final CollectionFilter filter;
  final CollectionSort sort;

  const CollectionListState({
    this.status = CollectionListStatus.initial,
    this.nodes = const <CollectionNode>[],
    this.hasReachedMax = false,
    this.errorMessage,
    this.parentNode,
    this.catalogItem,
    // By default, we only show immediate children of the root (depth = 1)
    this.filter = const CollectionFilter(
      minRelativeDepth: 1,
      maxRelativeDepth: 1,
    ),
    this.sort = const CollectionSort(
      field: CollectionSortField.createdAt,
      direction: CollectionSortDirection.descending,
    ),
  });

  bool get isEmpty => status == CollectionListStatus.success && nodes.isEmpty;

  /// Helper to determine if we are showing a flat search result across multiple depths
  bool get isDeepSearch =>
      filter.maxRelativeDepth == null || filter.maxRelativeDepth! > 1;

  CollectionListState copyWith({
    CollectionListStatus? status,
    List<CollectionNode>? nodes,
    bool? hasReachedMax,
    String? errorMessage,
    bool clearErrorMessage = false,
    CollectionNode? parentNode,
    CatalogItem? catalogItem,
    CollectionFilter? filter,
    CollectionSort? sort,
  }) {
    return CollectionListState(
      status: status ?? this.status,
      nodes: nodes ?? this.nodes,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      errorMessage: clearErrorMessage
          ? null
          : (errorMessage ?? this.errorMessage),
      parentNode: parentNode ?? this.parentNode,
      catalogItem: catalogItem ?? this.catalogItem,
      filter: filter ?? this.filter,
      sort: sort ?? this.sort,
    );
  }

  @override
  List<Object?> get props => [
    status,
    nodes,
    hasReachedMax,
    errorMessage,
    parentNode,
    catalogItem,
    filter,
    sort,
  ];
}
