import '../repositories/catalog_repository.dart';
import '../repositories/inventory_repository.dart';
import '../repositories/transaction_manager.dart';

/// Use Case to evaluate if an incomplete inventory set has gathered all required parts.
/// If complete, it flips the status and triggers the compression algorithm (deleting boring parts).
class InventoryVerifyItemCompletenessService {
  final InventoryRepository _inventoryRepository;
  final CatalogRepository _catalogRepository;
  final TransactionManager _transactionManager;

  const InventoryVerifyItemCompletenessService(
    this._inventoryRepository,
    this._catalogRepository,
    this._transactionManager,
  );

  Future<void> call(int parentInventoryId) async {
    await _transactionManager.execute(() async {
      final parentItem = await _inventoryRepository.getItemById(
        parentInventoryId,
      );
      if (parentItem == null ||
          parentItem.catalogId == null ||
          parentItem.isComplete) {
        return;
      }

      // 1. Get the blueprint from Catalog
      final catalogCompositions = await _catalogRepository.getCompositions(
        itemId: parentItem.catalogId!,
        asParent: true,
        offset: 0,
        limit: 10000,
      );

      // Create a map of required quantities: {catalogChildId: requiredQty}
      final requiredParts = <int, int>{};
      for (final comp in catalogCompositions) {
        if (comp.child?.id != null) {
          requiredParts[comp.child!.id!] = comp.quantity;
        }
      }

      // 2. Get current actual children in Inventory
      final currentChildren = await _inventoryRepository.getInventoryItems(
        offset: 0,
        limit: 10000,
        filter: InventoryFilter(parentId: parentInventoryId),
      );

      // Aggregate actual quantities: {catalogChildId: actualQty}
      final actualParts = <int, int>{};
      for (final child in currentChildren) {
        if (child.catalogId != null) {
          actualParts[child.catalogId!] =
              (actualParts[child.catalogId!] ?? 0) + child.quantity;
        }
      }

      // 3. Compare Actual vs Required
      bool isNowComplete = true;
      for (final entry in requiredParts.entries) {
        final requiredQty = entry.value;
        final actualQty = actualParts[entry.key] ?? 0;

        if (actualQty < requiredQty) {
          isNowComplete = false;
          break; // Missing parts, exit early
        }
      }

      // 4. Trigger Compression if complete
      if (isNowComplete) {
        final updatedParent = parentItem.markAsComplete(true);
        await _inventoryRepository.updateItem(updatedParent);

        final childIdsToDelete = <int>[];
        for (final child in currentChildren) {
          if (!child.hasDetailing && child.id != null) {
            childIdsToDelete.add(child.id!);
          }
        }

        if (childIdsToDelete.isNotEmpty) {
          await _inventoryRepository.deleteItems(childIdsToDelete);
        }
      }
    });
  }
}
