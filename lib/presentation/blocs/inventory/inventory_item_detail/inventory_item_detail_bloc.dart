import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/entities/catalog_item.dart';
import '../../../../domain/entities/catalog_composition.dart';
import '../../../../domain/entities/inventory_item.dart';
import '../../../../domain/repositories/inventory_repository.dart';
import '../../../../domain/usecases/catalog/get_catalog_item_by_id_usecase.dart';
import '../../../../domain/usecases/catalog/get_catalog_compositions_usecase.dart';
import '../../../../domain/usecases/inventory/get_inventory_item_by_id_usecase.dart';
import '../../../../domain/usecases/inventory/get_inventory_items_usecase.dart';
import '../../../../domain/usecases/inventory/delete_inventory_items_usecase.dart';
import '../../../../domain/usecases/inventory/detail_inventory_item_usecase.dart';

import 'inventory_item_detail_event.dart';
import 'inventory_item_detail_state.dart';

class InventoryItemDetailBloc
    extends Bloc<InventoryItemDetailEvent, InventoryItemDetailState> {
  final GetInventoryItemByIdUseCase _getInventoryItemById;
  final GetCatalogItemByIdUseCase _getCatalogItemById;
  final GetCatalogCompositionsUseCase _getCatalogCompositions;
  final GetInventoryItemsUseCase _getInventoryItems;
  final DeleteInventoryItemsUseCase _deleteInventoryItems;
  final DetailInventoryItemUseCase _detailInventoryItem;

  int? _currentItemId;

  InventoryItemDetailBloc(
    this._getInventoryItemById,
    this._getCatalogItemById,
    this._getCatalogCompositions,
    this._getInventoryItems,
    this._deleteInventoryItems,
    this._detailInventoryItem,
  ) : super(const InventoryItemDetailState()) {
    on<InventoryItemDetailFetched>(_onFetched);
    on<InventoryItemDetailRefreshed>(_onRefreshed);
    on<InventoryItemDetailDeleted>(_onDeleted);
    on<InventoryItemDetailGhostInstantiated>(_onGhostInstantiated);
  }

  Future<void> _onFetched(
    InventoryItemDetailFetched event,
    Emitter<InventoryItemDetailState> emit,
  ) async {
    _currentItemId = event.itemId;
    emit(state.copyWith(status: InventoryItemDetailStatus.loading));
    await _loadItemData(event.itemId, emit);
  }

  Future<void> _onRefreshed(
    InventoryItemDetailRefreshed event,
    Emitter<InventoryItemDetailState> emit,
  ) async {
    if (_currentItemId == null) return;
    await _loadItemData(_currentItemId!, emit);
  }

  Future<void> _onDeleted(
    InventoryItemDetailDeleted event,
    Emitter<InventoryItemDetailState> emit,
  ) async {
    if (_currentItemId == null) return;

    try {
      await _deleteInventoryItems([_currentItemId!]);
      emit(state.copyWith(popScreen: true));
    } catch (e) {
      emit(
        state.copyWith(
          status: InventoryItemDetailStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onGhostInstantiated(
    InventoryItemDetailGhostInstantiated event,
    Emitter<InventoryItemDetailState> emit,
  ) async {
    if (_currentItemId == null) return;

    try {
      emit(state.copyWith(status: InventoryItemDetailStatus.loading));

      // Instantiate the explicitly requested ghost item
      await _detailInventoryItem(
        parentId: _currentItemId!,
        catalogId: event.catalogChildId,
        catalogName: event.catalogChildName,
        catalogItemCode: event.catalogChildCode,
        quantity: event.requiredQuantity,
      );

      // Reload the data to reflect the newly instantiated item
      await _loadItemData(_currentItemId!, emit);
    } catch (e) {
      emit(
        state.copyWith(
          status: InventoryItemDetailStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      // Revert to success state to allow user to try again
      emit(
        state.copyWith(
          status: InventoryItemDetailStatus.success,
          clearErrorMessage: true,
        ),
      );
    }
  }

  /// Core data loading and blueprint merging logic
  Future<void> _loadItemData(
    int itemId,
    Emitter<InventoryItemDetailState> emit,
  ) async {
    try {
      final item = await _getInventoryItemById(itemId);
      if (item == null) throw Exception('Inventory item not found.');

      CatalogItem? catalogItem;
      List<CatalogComposition> catalogChildren = [];

      // Fetch Catalog Blueprint (if this item is based on a catalog definition)
      if (item.catalogId != null) {
        catalogItem = await _getCatalogItemById(item.catalogId!);

        if (item.catalogId != null) {
          catalogItem = await _getCatalogItemById(item.catalogId!);
          if (catalogItem != null) {
            catalogChildren = await _getCatalogCompositions(
              itemId: item.catalogId!,
              asParent: true,
              offset: 0,
              limit: 1000,
            );
          }
        }
      }

      // Fetch Physical Children (what is actually explicitly inside this container)
      final physicalChildren = await _getInventoryItems(
        offset: 0,
        limit: 1000,
        filter: InventoryFilter(parentId: itemId),
      );

      // Fetch Physical Parent (what this container is inside of, if anything)
      final List<InventoryItem> partOfPreview = [];
      if (item.parentId != null) {
        final parent = await _getInventoryItemById(item.parentId!);
        if (parent != null) {
          partOfPreview.add(parent);
        }
      }

      // Merge Logic: Expected (Catalog) vs Actual (Inventory)
      final List<InventoryCompositionRow> mergedPreview = [];

      // Map physical items by their catalogId for quick lookup
      final physicalChildrenMap = {
        for (var child in physicalChildren)
          if (child.catalogId != null) child.catalogId!: child,
      };

      // Match blueprint requirements with physical items
      for (final comp in catalogChildren) {
        if (comp.child != null) {
          final actualItem = physicalChildrenMap[comp.child!.id];
          mergedPreview.add(
            InventoryCompositionRow(
              catalogChild: comp.child!,
              requiredQuantity: comp.quantity,
              actualItem: actualItem, // Will be null if it's a "ghost"
            ),
          );
          // Remove from map to track any unexpected extra items
          physicalChildrenMap.remove(comp.child!.id);
        }
      }

      // Add unexpected physical items (items placed in the container but not in the original blueprint)
      for (final extraChild in physicalChildrenMap.values) {
        if (extraChild.catalogRef != null) {
          mergedPreview.add(
            InventoryCompositionRow(
              catalogChild: extraChild.catalogRef!,
              requiredQuantity: 0, // Not required by blueprint
              actualItem: extraChild,
            ),
          );
        }
      }

      emit(
        state.copyWith(
          status: InventoryItemDetailStatus.success,
          item: item,
          catalogItem: catalogItem,
          consistsOfPreview: mergedPreview,
          partOfPreview: partOfPreview,
          clearErrorMessage: true,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: InventoryItemDetailStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
