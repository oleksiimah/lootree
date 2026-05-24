import '../../data/models/entity_node.dart';

abstract class CollectionState {}

class CollectionInitial extends CollectionState {}

class CollectionLoading extends CollectionState {}

class CollectionLoaded extends CollectionState {
  final List<EntityNode> nodes;

  CollectionLoaded(this.nodes);
}

class CollectionError extends CollectionState {
  final String message;

  CollectionError(this.message);
}