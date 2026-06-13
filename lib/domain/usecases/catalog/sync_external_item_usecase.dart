import '../../repositories/catalog_discovery_repository.dart';
import '../../entities/catalog_item.dart';
import '../../repositories/catalog_repository.dart';
import '../../repositories/transaction_manager.dart';

/// Use Case for deeply synchronizing an item from the external API.
/// It fetches the item, identifies missing children, fetches them in bulk,
/// saves everything to the local database, and establishes relationships.
class SyncExternalItemUseCase {
  final CatalogRepository _repository;
  final CatalogDiscoveryRepository _remoteDatasource;
  final TransactionManager _transactionManager;

  const SyncExternalItemUseCase(
    this._repository,
    this._remoteDatasource,
    this._transactionManager,
  );

  Future<int?> call(String apiQuery) async {
    // Fetch the main parent item from API
    final detailedItem = await _remoteDatasource.getItemDetails(apiQuery);
    if (detailedItem == null) return null;

    // Save or Update Parent in local DB
    final existingParent = await _repository.getItemByApiQuery(apiQuery);

    final int parentId = await _transactionManager.execute(() async {
      if (existingParent != null) {
        // Safely merge existing user tags with any new tags from the API
        final mergedTags = <String>{
          ...existingParent.tags,
          ...detailedItem.tags,
        }.toList();

        final updatedParent = existingParent.copyWith(
          name: detailedItem.name,
          photoUrl: detailedItem.photoUrl,
          newPrice: detailedItem.newPrice,
          usedPrice: detailedItem.usedPrice,
          tags: mergedTags,
          updatedAt: DateTime.now(),
        );
        await _repository.updateItem(updatedParent);
        return existingParent.id!;
      } else {
        final localItem = CatalogItem(
          name: detailedItem.name,
          itemCode: detailedItem.itemCode,
          photoUrl: detailedItem.photoUrl,
          newPrice: detailedItem.newPrice,
          usedPrice: detailedItem.usedPrice,
          apiQuery: detailedItem.sourceReference,
          tags: detailedItem.tags,
        );
        return await _repository.createItem(localItem);
      }
    });

    if (detailedItem.consistsOfQueries.isEmpty) return parentId;

    // Identify missing children
    final missingQueries = <String>[];
    final knownChildrenIds = <String, int>{};

    for (final query in detailedItem.consistsOfQueries.keys) {
      final localChild = await _repository.getItemByApiQuery(query);
      if (localChild != null && localChild.id != null) {
        knownChildrenIds[query] = localChild.id!;
      } else {
        missingQueries.add(query);
      }
    }

    // Fetch missing children and save locally
    if (missingQueries.isNotEmpty) {
      final bulkItems = await _remoteDatasource.syncItemsBulk(missingQueries);

      await _transactionManager.execute(() async {
        final newCatalogItems = bulkItems
            .map(
              (item) => CatalogItem(
                name: item.name,
                itemCode: item.itemCode,
                photoUrl: item.photoUrl,
                apiQuery: item.sourceReference,
                tags: item.tags,
              ),
            )
            .toList();

        if (newCatalogItems.isNotEmpty) {
          final newIds = await _repository.createItemsBulk(newCatalogItems);

          for (int i = 0; i < bulkItems.length; i++) {
            knownChildrenIds[bulkItems[i].sourceReference] = newIds[i];
          }
        }
      });
    }

    // Establish all Composition links safely
    await _transactionManager.execute(() async {
      for (final entry in detailedItem.consistsOfQueries.entries) {
        final childId = knownChildrenIds[entry.key];
        if (childId != null) {
          await _repository.addComposition(
            parentId: parentId,
            childId: childId,
            quantity: entry.value,
          );
        }
      }
    });

    return parentId;
  }
}
