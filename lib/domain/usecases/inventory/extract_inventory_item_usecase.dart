import '../../entities/inventory_item.dart';
import '../../repositories/catalog_repository.dart';
import '../../repositories/collection_repository.dart';
import '../../repositories/inventory_repository.dart';
import '../../repositories/transaction_manager.dart';
import '../../services/collection_aggregation_service.dart';

/// Use Case for extracting an item from its parent container (e.g., a set).
///
/// If the parent was marked as complete, this action breaks the completeness
/// and triggers "decompression" — instantiating all remaining ghost parts in the database.
/// Automatically handles cross-domain synchronization if the item is moved to a collection.
class ExtractInventoryItemUseCase {
  final InventoryRepository _inventoryRepository;
  final CatalogRepository _catalogRepository;
  final CollectionRepository _collectionRepository;
  final CollectionAggregationService _aggregationService;
  final TransactionManager _transactionManager;

  static const int _chunkSize = 500;

  const ExtractInventoryItemUseCase(
    this._inventoryRepository,
    this._catalogRepository,
    this._collectionRepository,
    this._aggregationService,
    this._transactionManager,
  );

  Future<void> call({
    required int inventoryChildId,
    int? targetParentId,
    int? targetCollectionId,
  }) async {
    await _transactionManager.execute(() async {
      final childItem = await _inventoryRepository.getItemById(
        inventoryChildId,
      );

      if (childItem == null) {
        throw Exception('Item with id $inventoryChildId not found.');
      }
      if (childItem.parentId == null) {
        throw StateError('Item is not inside any parent. Cannot extract.');
      }

      final parentId = childItem.parentId!;
      final parentItem = await _inventoryRepository.getItemById(parentId);

      if (parentItem == null) {
        throw Exception('Parent item not found.');
      }

      final oldCollectionId = childItem.collectionId;
      final childQuantity = childItem.quantity;

      // 1. Update the extracted child item
      final extractedChild = childItem.copyWith(
        parentId: targetParentId,
        collectionId: targetCollectionId,
        updatedAt: DateTime.now(),
      );
      await _inventoryRepository.updateItem(extractedChild);

      // 2. Handle Cross-Domain Sync (Collection Progress)
      if (oldCollectionId != targetCollectionId) {
        // Deduct from old collection
        if (oldCollectionId != null) {
          final oldNode = await _collectionRepository.getNodeById(
            oldCollectionId,
          );
          if (oldNode != null) {
            final newProgress = (oldNode.cachedProgress - childQuantity).clamp(
              0,
              999999,
            );
            final updatedOldNode = oldNode.updateProgress(newProgress);
            await _collectionRepository.updateNode(updatedOldNode);

            if (updatedOldNode.parentId != null) {
              await _aggregationService.recalculateForNode(
                updatedOldNode.parentId!,
              );
            }
          }
        }

        // Add to new collection
        if (targetCollectionId != null) {
          final newNode = await _collectionRepository.getNodeById(
            targetCollectionId,
          );
          if (newNode != null) {
            final updatedNewNode = newNode.updateProgress(
              newNode.cachedProgress + childQuantity,
            );
            await _collectionRepository.updateNode(updatedNewNode);

            if (updatedNewNode.parentId != null) {
              await _aggregationService.recalculateForNode(
                updatedNewNode.parentId!,
              );
            }
          }
        }
      }

      // 3. Handle Parent Decompression
      if (parentItem.isComplete && parentItem.catalogId != null) {
        final updatedParent = parentItem.markAsComplete(false);
        await _inventoryRepository.updateItem(updatedParent);

        // Fetch catalog blueprint (Chunking not strictly needed here as blueprints are usually < 500 parts,
        // but can be added if needed. Assuming 500 is safe for a single blueprint).
        final catalogCompositions = await _catalogRepository.getCompositions(
          itemId: parentItem.catalogId!,
          asParent: true,
          offset: 0,
          limit: _chunkSize,
        );

        // Safely fetch all currently explicit children using chunking
        final explicitChildren = <InventoryItem>[];
        int offset = 0;
        bool hasMore = true;

        while (hasMore) {
          final chunk = await _inventoryRepository.getInventoryItems(
            offset: offset,
            limit: _chunkSize,
            filter: InventoryFilter(parentId: parentId),
          );

          if (chunk.isEmpty) break;
          explicitChildren.addAll(chunk);

          if (chunk.length < _chunkSize) {
            hasMore = false;
          } else {
            offset += _chunkSize;
          }
        }

        // Map existing explicit quantities
        final existingQuantities = <int, int>{};
        for (final child in explicitChildren) {
          if (child.catalogId != null && child.id != inventoryChildId) {
            existingQuantities[child.catalogId!] =
                (existingQuantities[child.catalogId!] ?? 0) + child.quantity;
          }
        }

        // Generate missing "Ghost" items
        final missingItemsToCreate = <InventoryItem>[];

        for (final comp in catalogCompositions) {
          if (comp.child?.id == null) continue;

          final requiredQty = comp.quantity;
          final existingQty = existingQuantities[comp.child!.id!] ?? 0;
          final missingQty = requiredQty - existingQty;

          if (missingQty > 0) {
            missingItemsToCreate.add(
              InventoryItem(
                catalogId: comp.child!.id,
                catalogName: comp.child!.name,
                catalogItemCode: comp.child!.itemCode,
                parentId: parentId,
                quantity: missingQty,
                isComplete: true,
              ),
            );
          }
        }

        // Bulk insert all decompressed parts
        if (missingItemsToCreate.isNotEmpty) {
          // Optimization: If your repository doesn't have createItemsBulk yet,
          // iterating is fine within the transaction.
          for (final missingItem in missingItemsToCreate) {
            await _inventoryRepository.createItem(missingItem);
          }
        }
      }
    });
  }
}
