import '../../entities/inventory_item.dart';
import '../../repositories/inventory_repository.dart';

/// Use Case for retrieving detailed information about a single inventory item.
/// Expected to preload the linked CatalogItem for instantaneous UI rendering.
class GetInventoryItemByIdUseCase {
  final InventoryRepository _repository;

  const GetInventoryItemByIdUseCase(this._repository);

  Future<InventoryItem?> call(int id) async {
    return await _repository.getItemById(id);
  }
}
