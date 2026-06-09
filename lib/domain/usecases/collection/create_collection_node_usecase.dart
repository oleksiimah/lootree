import '../../entities/collection_node.dart';
import '../../entities/enums.dart';
import '../../repositories/collection_repository.dart';
import '../../repositories/transaction_manager.dart';
import '../../services/collection_aggregation_service.dart';

/// Use Case for creating a new node in the collection tree.
///
/// Enforces domain rules regarding leaf vs logical nodes, saves the node,
/// and triggers Bottom-Up tree recalculation if it's added to an existing parent.
class CreateCollectionNodeUseCase {
  final CollectionRepository _repository;
  final CollectionAggregationService _aggregationService;
  final TransactionManager _transactionManager;

  const CreateCollectionNodeUseCase(
    this._repository,
    this._aggregationService,
    this._transactionManager,
  );

  Future<int> call({
    required String name,
    required LogicalType logicalType,
    int targetCollectionQty = 1,
    int? parentId,
    int? catalogId,
  }) async {
    // Fail fast on domain logic inconsistencies
    if (logicalType == LogicalType.leaf && catalogId == null) {
      throw ArgumentError('Leaf nodes must be linked to a catalog item.');
    }
    if (logicalType != LogicalType.leaf && catalogId != null) {
      throw ArgumentError(
        'Logical nodes (AND/OR) cannot be directly linked to a catalog item.',
      );
    }

    return await _transactionManager.execute(() async {
      final newNode = CollectionNode(
        name: name,
        logicalType: logicalType,
        targetCollectionQty: targetCollectionQty,
        parentId: parentId,
        catalogId: catalogId,
      );

      final newId = await _repository.createNode(newNode);

      // Trigger recalculation for the parent node.
      if (parentId != null) {
        await _aggregationService.recalculateForNode(parentId);
      }

      return newId;
    });
  }
}
