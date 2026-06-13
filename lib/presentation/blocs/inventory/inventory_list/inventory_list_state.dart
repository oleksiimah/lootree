import 'package:equatable/equatable.dart';
import '../../../../domain/entities/inventory_item.dart';
import '../../../../domain/repositories/inventory_repository.dart';

enum InventoryListStatus { initial, loading, success, failure }

class InventoryListState extends Equatable {
  final InventoryListStatus status;
  final List<InventoryItem> items;
  final bool hasReachedMax;
  final String? errorMessage;

  final InventoryFilter filter;
  final InventorySort sort;

  const InventoryListState({
    this.status = InventoryListStatus.initial,
    this.items = const <InventoryItem>[],
    this.hasReachedMax = false,
    this.errorMessage,
    this.filter = const InventoryFilter(),
    this.sort = const InventorySort(
      field: InventorySortField.createdAt,
      direction: InventorySortDirection.descending,
    ),
  });

  bool get isEmpty => status == InventoryListStatus.success && items.isEmpty;

  InventoryListState copyWith({
    InventoryListStatus? status,
    List<InventoryItem>? items,
    bool? hasReachedMax,
    String? errorMessage,
    bool clearErrorMessage = false,
    InventoryFilter? filter,
    InventorySort? sort,
  }) {
    return InventoryListState(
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
