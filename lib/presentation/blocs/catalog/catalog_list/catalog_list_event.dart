import 'package:equatable/equatable.dart';
import '../../../../domain/repositories/catalog_repository.dart';

sealed class CatalogListEvent extends Equatable {
  const CatalogListEvent();

  @override
  List<Object?> get props => [];
}

class CatalogListFetched extends CatalogListEvent {}

class CatalogListRefreshed extends CatalogListEvent {}

class CatalogListFilterChanged extends CatalogListEvent {
  final CatalogFilter? filter;
  final CatalogSort? sort;

  const CatalogListFilterChanged({this.filter, this.sort});

  @override
  List<Object?> get props => [filter, sort];
}

class CatalogListItemUpdated extends CatalogListEvent {
  final int itemId;

  const CatalogListItemUpdated(this.itemId);

  @override
  List<Object?> get props => [itemId];
}

class CatalogListItemDeleted extends CatalogListEvent {
  final int itemId;

  const CatalogListItemDeleted(this.itemId);

  @override
  List<Object?> get props => [itemId];
}

/// Triggered when the user wants to sync all currently displayed items.
class CatalogListMassSyncRequested extends CatalogListEvent {}
