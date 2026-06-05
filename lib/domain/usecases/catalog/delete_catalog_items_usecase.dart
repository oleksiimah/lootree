import 'package:lootree/domain/entities/local/catalog_item.dart';
import '../../repositories/catalog_repository.dart';
import '../../repositories/transaction_manager.dart';

enum CatalogDeleteResult { deleted, archived, notFound }

/// Use Case for smart deletion of Catalog Items.
/// Manages the entire process as a single atomic Unit of Work.
class DeleteCatalogItemsUseCase {
  final CatalogRepository _repository;
  final TransactionManager _transactionManager;

  const DeleteCatalogItemsUseCase(this._repository, this._transactionManager);

  Future<Map<int, CatalogDeleteResult>> call(List<int> ids) async {
    if (ids.isEmpty) return {};

    final results = <int, CatalogDeleteResult>{};
    final idsToHardDelete = <int>[];
    final itemsToArchive = <CatalogItem>[];

    // Analyze and distribute business rules
    for (final id in ids) {
      final item = await _repository.getItemById(id);

      if (item == null) {
        results[id] = CatalogDeleteResult.notFound;
        continue;
      }

      if (item.totalInventoryCount > 0 || item.totalCollectionCount > 0) {
        itemsToArchive.add(item.archive());
        results[id] = CatalogDeleteResult.archived;
      } else {
        idsToHardDelete.add(id);
        results[id] = CatalogDeleteResult.deleted;
      }
    }

    // Execute everything as a single atomic transaction.
    await _transactionManager.execute(() async {
      if (idsToHardDelete.isNotEmpty) {
        await _repository.deleteItems(idsToHardDelete);
      }
      if (itemsToArchive.isNotEmpty) {
        await _repository.updateItemsBulk(itemsToArchive);
      }
    });

    return results;
  }
}
