import 'package:equatable/equatable.dart';
import '../../../../domain/repositories/inventory_repository.dart';

sealed class InventoryListEvent extends Equatable {
  const InventoryListEvent();

  @override
  List<Object?> get props => [];
}

/// Triggers fetching the next page of items.
class InventoryListFetched extends InventoryListEvent {}

/// Triggers a hard refresh of the local list.
class InventoryListRefreshed extends InventoryListEvent {}

/// Triggers a reload with new filtering or sorting parameters.
class InventoryListFilterChanged extends InventoryListEvent {
  final InventoryFilter? filter;
  final InventorySort? sort;

  const InventoryListFilterChanged({this.filter, this.sort});

  @override
  List<Object?> get props => [filter, sort];
}

/// Triggered when a specific item is updated (e.g., from an external sync or local edit).
class InventoryListItemUpdated extends InventoryListEvent {
  final int itemId;

  const InventoryListItemUpdated(this.itemId);

  @override
  List<Object?> get props => [itemId];
}

/// Triggered when an item is deleted.
class InventoryListItemDeleted extends InventoryListEvent {
  final int itemId;

  const InventoryListItemDeleted(this.itemId);

  @override
  List<Object?> get props => [itemId];
}

/// Triggered when the user wants to sync external data for all currently displayed items.
class InventoryListMassSyncRequested extends InventoryListEvent {}
