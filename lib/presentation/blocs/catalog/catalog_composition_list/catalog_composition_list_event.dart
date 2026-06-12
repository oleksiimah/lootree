import 'package:equatable/equatable.dart';
import '../../../../domain/repositories/catalog_repository.dart';

sealed class CatalogCompositionListEvent extends Equatable {
  const CatalogCompositionListEvent();

  @override
  List<Object?> get props => [];
}

class CatalogCompositionListFetched extends CatalogCompositionListEvent {}

class CatalogCompositionListRefreshed extends CatalogCompositionListEvent {}

class CatalogCompositionListFilterChanged extends CatalogCompositionListEvent {
  final CatalogFilter? filter;
  final CatalogSort? sort;

  const CatalogCompositionListFilterChanged({this.filter, this.sort});

  @override
  List<Object?> get props => [filter, sort];
}

/// Triggered when a link is removed (e.g., user removes a part from a custom set)
class CatalogCompositionRemoved extends CatalogCompositionListEvent {
  final int compositionId;

  const CatalogCompositionRemoved(this.compositionId);

  @override
  List<Object?> get props => [compositionId];
}

/// Triggered when the quantity of a specific composition is changed
class CatalogCompositionQuantityUpdated extends CatalogCompositionListEvent {
  final int compositionId;
  final int newQuantity;

  const CatalogCompositionQuantityUpdated(this.compositionId, this.newQuantity);

  @override
  List<Object?> get props => [compositionId, newQuantity];
}
