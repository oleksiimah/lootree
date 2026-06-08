import '../../repositories/catalog_discovery_repository.dart';
import '../../entities/catalog_item.dart';
import '../../repositories/catalog_repository.dart';
import '../../repositories/transaction_manager.dart';

/// Use Case for deeply synchronizing an item from the external API.
/// It recursively fetches the item and all its children, saving them
/// to the local database while maintaining parent-child relationships.
class SyncExternalItemUseCase {
  final CatalogRepository _repository;
  final CatalogDiscoveryRepository _remoteDatasource;
  final TransactionManager _transactionManager;

  const SyncExternalItemUseCase(
    this._repository,
    this._remoteDatasource,
    this._transactionManager,
  );

  /// Recursively fetches an item and its descendants from the API
  /// Returns the local database ID of the synced item.
  Future<int?> call(String apiQuery) async {
    // Check if it already exists locally
    final existingItem = await _repository.getItemByApiQuery(apiQuery);
    if (existingItem != null) return existingItem.id;

    // Fetch from API (OUTSIDE of database transaction)
    final detailedItem = await _remoteDatasource.getItemDetails(apiQuery);
    if (detailedItem == null) return null;

    final localItem = CatalogItem(
      name: detailedItem.name,
      itemCode: detailedItem.itemCode,
      photoUrl: detailedItem.photoUrl,
      newPrice: detailedItem.newPrice,
      usedPrice: detailedItem.usedPrice,
      apiQuery: detailedItem.sourceReference,
    );

    // Save parent
    final parentId = await _transactionManager.execute(() async {
      return await _repository.createItem(localItem);
    });

    // Recursively sync children
    for (final entry in detailedItem.consistsOfQueries.entries) {
      final childQuery = entry.key;
      final quantity = entry.value;

      final childId = await call(childQuery); // Recursive call

      if (childId != null) {
        // Link child to parent inside a fast transaction
        await _transactionManager.execute(() async {
          await _repository.addComposition(
            parentId: parentId,
            childId: childId,
            quantity: quantity,
          );
        });
      }
    }

    return parentId;
  }
}
