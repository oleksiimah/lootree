import '../entities/collection_node.dart';
import '../entities/enums.dart';
import '../repositories/collection_repository.dart';

/// Domain Service for maintaining consistency of aggregate values in the collection tree.
///
/// Applies Bottom-Up propagation. This is NOT a distinct Use Case, but an internal
/// domain mechanism invoked by Use Cases (like MoveNode, UpdateNode) to ensure
/// that logical nodes (AND/OR) reflect the correct sum/average of their children.
class CollectionAggregationService {
  final CollectionRepository _repository;

  // Safe chunk size for memory-efficient database reading
  static const int _chunkSize = 250;

  const CollectionAggregationService(this._repository);

  Future<void> recalculateForNode(int nodeId) async {
    final node = await _repository.getNodeById(nodeId);
    if (node == null || node.logicalType == LogicalType.leaf) return;

    final children = await _fetchAllImmediateChildren(nodeId);

    if (children.isEmpty) {
      await _updateNodeIfChanged(node, newPrice: 0, usedPrice: 0, progress: 0);
      return;
    }

    int calculatedNewPrice = 0;
    int calculatedUsedPrice = 0;
    int calculatedProgress = 0;

    if (node.logicalType == LogicalType.and) {
      for (final child in children) {
        calculatedNewPrice += child.displayNewPrice;
        calculatedUsedPrice += child.displayUsedPrice;
        calculatedProgress += child.cachedProgress;
      }
    } else if (node.logicalType == LogicalType.or) {
      for (final child in children) {
        calculatedNewPrice += child.displayNewPrice;
        calculatedUsedPrice += child.displayUsedPrice;
        if (child.cachedProgress > calculatedProgress) {
          calculatedProgress = child.cachedProgress;
        }
      }
      calculatedNewPrice = calculatedNewPrice ~/ children.length;
      calculatedUsedPrice = calculatedUsedPrice ~/ children.length;
    }

    await _updateNodeIfChanged(
      node,
      newPrice: calculatedNewPrice,
      usedPrice: calculatedUsedPrice,
      progress: calculatedProgress,
    );
  }

  /// Safely fetches all children by sequentially iterating through repository pagination.
  Future<List<CollectionNode>> _fetchAllImmediateChildren(int parentId) async {
    final allChildren = <CollectionNode>[];
    int currentOffset = 0;

    while (true) {
      final page = await _repository.getCollectionNodes(
        offset: currentOffset,
        limit: _chunkSize,
        filter: CollectionFilter(
          currentRootId: parentId,
          minRelativeDepth: 1,
          maxRelativeDepth: 1,
        ),
      );

      if (page.isEmpty) break;

      allChildren.addAll(page);

      // If the page is smaller than the chunk size, we've reached the end
      if (page.length < _chunkSize) break;

      currentOffset += _chunkSize;
    }

    return allChildren;
  }

  Future<void> _updateNodeIfChanged(
    CollectionNode node, {
    required int newPrice,
    required int usedPrice,
    required int progress,
  }) async {
    final hasChanged =
        node.cachedNewPrice != newPrice ||
        node.cachedUsedPrice != usedPrice ||
        node.cachedProgress != progress;

    if (!hasChanged) return;

    final updatedNode = node.copyWith(
      cachedNewPrice: newPrice,
      cachedUsedPrice: usedPrice,
      cachedProgress: progress,
    );

    await _repository.updateNode(updatedNode);

    // Bottom-up recursion to parent
    if (updatedNode.parentId != null) {
      await recalculateForNode(updatedNode.parentId!);
    }
  }
}
