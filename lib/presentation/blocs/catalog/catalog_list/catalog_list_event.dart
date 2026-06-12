import 'package:equatable/equatable.dart';
import '../../../../domain/repositories/catalog_repository.dart';

/// Base class for all Catalog List events.
sealed class CatalogListEvent extends Equatable {
  const CatalogListEvent();

  @override
  List<Object?> get props => [];
}

/// Triggered when the UI needs to fetch items
/// (either the initial load or scrolling down to load more).
class CatalogListFetched extends CatalogListEvent {}

/// Triggered when the user pulls down to refresh the list.
class CatalogListRefreshed extends CatalogListEvent {}

/// Triggered when the user types in the search bar, changes sorting, or applies tags.
class CatalogListFilterChanged extends CatalogListEvent {
  final CatalogFilter? filter;
  final CatalogSort? sort;

  const CatalogListFilterChanged({this.filter, this.sort});

  @override
  List<Object?> get props => [filter, sort];
}

/// Triggered by the global AppSyncBloc when an item in this list has been updated in the DB.
class CatalogListItemUpdated extends CatalogListEvent {
  final int itemId;

  const CatalogListItemUpdated(this.itemId);

  @override
  List<Object?> get props => [itemId];
}

/// Triggered when an item is deleted (e.g., from the details screen)
/// so it can be removed from the current list without a full refresh.
class CatalogListItemDeleted extends CatalogListEvent {
  final int itemId;

  const CatalogListItemDeleted(this.itemId);

  @override
  List<Object?> get props => [itemId];
}
