import '../../entities/enums.dart';
import '../../repositories/collection_repository.dart';
import '../../repositories/transaction_manager.dart';
import '../../services/collection_aggregation_service.dart';

/// Use Case for updating an existing collection node.
///
/// Modifies primitive attributes. Crucially enforces structural rules
/// (protecting leaf vs logical constraints) and triggers a tree recalculation
/// if the logical type (AND/OR) is modified, as it alters aggregation math.
class UpdateCollectionNodeUseCase {
  final CollectionRepository _repository;
  final CollectionAggregationService _aggregationService;
  final TransactionManager _transactionManager;

  const UpdateCollectionNodeUseCase(
    this._repository,
    this._aggregationService,
    this._transactionManager,
  );

  Future<void> call({
    required int id,
    String? name,
    LogicalType? logicalType,
    int? targetCollectionQty,
  }) async {
    if (targetCollectionQty != null && targetCollectionQty < 1) {
      throw ArgumentError('Target collection quantity must be at least 1.');
    }

    await _transactionManager.execute(() async {
      final existingNode = await _repository.getNodeById(id);

      if (existingNode == null) {
        throw Exception('Collection node with id $id not found.');
      }

      // Protect from corrupting the tree structure
      if (logicalType != null && logicalType != existingNode.logicalType) {
        if (logicalType == LogicalType.leaf && existingNode.catalogId == null) {
          throw StateError(
            'Cannot convert to a leaf node without a linked catalog item.',
          );
        }
        if (logicalType != LogicalType.leaf && existingNode.catalogId != null) {
          throw StateError('Cannot convert a leaf node to a logical node.');
        }
      }

      final updatedNode = existingNode.copyWith(
        name: name,
        logicalType: logicalType,
        targetCollectionQty: targetCollectionQty,
        updatedAt: DateTime.now(),
      );

      await _repository.updateNode(updatedNode);

      // If the mathematical rules of this folder changed, we must re-evaluate its contents
      if (logicalType != null && logicalType != existingNode.logicalType) {
        await _aggregationService.recalculateForNode(id);
      }
    });
  }
}
