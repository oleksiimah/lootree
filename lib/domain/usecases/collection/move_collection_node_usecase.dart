import '../../repositories/collection_repository.dart';
import '../../repositories/transaction_manager.dart';
import '../../services/collection_aggregation_service.dart';

/// Use Case for moving a collection node to a new location in the tree.
///
/// Ensures that circular dependencies are prevented (a node cannot be moved
/// into itself or its descendants). It delegates the physical path updates
/// to the repository and safely recalculates the mathematical aggregates
/// for both the old and new branches of the tree.
class MoveCollectionNodeUseCase {
  final CollectionRepository _repository;
  final CollectionAggregationService _aggregationService;
  final TransactionManager _transactionManager;

  const MoveCollectionNodeUseCase(
    this._repository,
    this._aggregationService,
    this._transactionManager,
  );

  Future<void> call({required int nodeId, required int? newParentId}) async {
    if (nodeId == newParentId) {
      throw ArgumentError('A node cannot be moved into itself.');
    }

    await _transactionManager.execute(() async {
      final nodeToMove = await _repository.getNodeById(nodeId);
      if (nodeToMove == null) {
        throw Exception('Collection node with id $nodeId not found.');
      }

      final oldParentId = nodeToMove.parentId;

      // If the location isn't actually changing, exit early
      if (oldParentId == newParentId) return;

      // Structural Integrity: Circular Dependency Check
      if (newParentId != null) {
        final newParent = await _repository.getNodeById(newParentId);
        if (newParent == null) {
          throw Exception('Target parent node not found.');
        }

        // Using Materialized Path to prevent moving a parent into its own child.
        final nodePathIndicator = '/$nodeId/';
        if (newParent.fullPath.contains(nodePathIndicator)) {
          throw StateError(
            'Circular dependency detected. Cannot move a node into its own descendant.',
          );
        }
      }

      // Perform the physical move in the database.
      await _repository.moveNode(nodeId: nodeId, newParentId: newParentId);

      // Cross-branch synchronization (Bottom-Up Recalculation)
      if (oldParentId != null) {
        await _aggregationService.recalculateForNode(oldParentId);
      }

      // Add amounts to the new branch
      if (newParentId != null) {
        await _aggregationService.recalculateForNode(newParentId);
      }
    });
  }
}
