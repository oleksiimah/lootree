import 'package:equatable/equatable.dart';
import '../../../../domain/repositories/collection_repository.dart';

sealed class CollectionListEvent extends Equatable {
  const CollectionListEvent();

  @override
  List<Object?> get props => [];
}

/// Triggers fetching the next page of collection nodes.
class CollectionListFetched extends CollectionListEvent {}

/// Triggers a hard refresh of the current list.
class CollectionListRefreshed extends CollectionListEvent {}

/// Triggers a reload with new filtering or sorting parameters.
/// Useful for deep searches across the entire tree.
class CollectionListFilterChanged extends CollectionListEvent {
  final CollectionFilter? filter;
  final CollectionSort? sort;

  const CollectionListFilterChanged({this.filter, this.sort});

  @override
  List<Object?> get props => [filter, sort];
}

/// Triggered when a node is externally updated (e.g., progress changed).
class CollectionListNodeUpdated extends CollectionListEvent {
  final int nodeId;

  const CollectionListNodeUpdated(this.nodeId);

  @override
  List<Object?> get props => [nodeId];
}

/// Triggered when a node is deleted.
class CollectionListNodeDeleted extends CollectionListEvent {
  final int nodeId;

  const CollectionListNodeDeleted(this.nodeId);

  @override
  List<Object?> get props => [nodeId];
}
