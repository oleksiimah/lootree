import '../../entities/collection_node.dart';
import '../../repositories/collection_repository.dart';

/// Use Case for retrieving the detailed state of a single collection node.
/// Expected to preload the linked CatalogItem for instantaneous UI rendering.
class GetCollectionNodeByIdUseCase {
  final CollectionRepository _repository;

  const GetCollectionNodeByIdUseCase(this._repository);

  /// Executes the use case.
  /// Returns null if the node with the provided [id] does not exist.
  Future<CollectionNode?> call(int id) async {
    return await _repository.getNodeById(id);
  }
}
