import '../../entities/inventory_item.dart';
import '../../repositories/inventory_repository.dart';

/// Use Case for retrieving a paginated list of inventory items.
/// Powers the main grid/list view with optional filters.
class GetInventoryItemsUseCase {
  final InventoryRepository _repository;

  const GetInventoryItemsUseCase(this._repository);

  Future<List<InventoryItem>> call({
    required int offset,
    required int limit,
    InventoryFilter? filter,
    InventorySort? sort,
  }) async {
    return await _repository.getInventoryItems(
      offset: offset,
      limit: limit,
      filter: filter,
      sort: sort,
    );
  }
}
