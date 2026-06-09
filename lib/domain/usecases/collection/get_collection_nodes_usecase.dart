import '../../entities/collection_node.dart';
import '../../repositories/collection_repository.dart';

/// Use Case for retrieving a paginated list of collection nodes.
///
/// Supports advanced tree navigation and cross-domain filtering
/// by utilizing the [CollectionFilter] configuration.
class GetCollectionNodesUseCase {
  final CollectionRepository _repository;

  const GetCollectionNodesUseCase(this._repository);

  Future<List<CollectionNode>> call({
    required int offset,
    required int limit,
    CollectionFilter? filter,
    CollectionSort? sort,
  }) async {
    return await _repository.getCollectionNodes(
      offset: offset,
      limit: limit,
      filter: filter,
      sort: sort,
    );
  }
}
