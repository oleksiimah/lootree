import 'package:equatable/equatable.dart';

sealed class CatalogItemDetailEvent extends Equatable {
  const CatalogItemDetailEvent();

  @override
  List<Object?> get props => [];
}

/// Dispatched when the screen is first opened.
class CatalogItemDetailFetched extends CatalogItemDetailEvent {
  final int itemId;

  const CatalogItemDetailFetched(this.itemId);

  @override
  List<Object?> get props => [itemId];
}

/// Dispatched by a Pull-to-Refresh action to reload data from the local DB.
class CatalogItemDetailRefreshed extends CatalogItemDetailEvent {}

/// Dispatched internally when the global AppSyncBloc successfully updates this item via API.
class CatalogItemDetailExternalUpdate extends CatalogItemDetailEvent {}

/// Dispatched when the user clicks "Delete" from the menu.
class CatalogItemDetailDeleted extends CatalogItemDetailEvent {}
