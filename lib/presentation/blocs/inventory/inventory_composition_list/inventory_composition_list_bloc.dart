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
import '../../../../domain/usecases/inventory/detail_inventory_item_usecase.dart';
import '../../../../domain/usecases/inventory/update_inventory_item_usecase.dart';

import 'inventory_composition_list_event.dart';
import 'inventory_composition_list_state.dart';

class InventoryCompositionListBloc
    extends Bloc<InventoryCompositionListEvent, InventoryCompositionListState> {
  final GetInventoryItemByIdUseCase _getInventoryItemById;
  final GetCatalogItemByIdUseCase _getCatalogItemById;
  final GetCatalogCompositionsUseCase _getCatalogCompositions;
  final GetInventoryItemsUseCase _getInventoryItems;
  final DetailInventoryItemUseCase _detailInventoryItem;
  final UpdateInventoryItemUseCase _updateInventoryItem;

  InventoryCompositionListBloc(
    this._getInventoryItemById,
    this._getCatalogItemById,
    this._getCatalogCompositions,
    this._getInventoryItems,
    this._detailInventoryItem,
    this._updateInventoryItem,
  ) : super(const InventoryCompositionListState()) {
    on<InventoryCompositionListFetched>(_onFetched);
    on<InventoryCompositionListRefreshed>(_onRefreshed);
    on<InventoryCompositionListGhostInstantiated>(_onGhostInstantiated);
    on<InventoryCompositionListItemQuantityUpdated>(_onQuantityUpdated);
  }

  Future<void> _onFetched(
    InventoryCompositionListFetched event,
    Emitter<InventoryCompositionListState> emit,
  ) async {
    emit(
      state.copyWith(
        status: InventoryCompositionListStatus.loading,
        parentId: event.parentId,
      ),
    );
    await _loadData(event.parentId, emit);
  }

  Future<void> _onRefreshed(
    InventoryCompositionListRefreshed event,
    Emitter<InventoryCompositionListState> emit,
  ) async {
    if (state.parentId == null) return;
    await _loadData(state.parentId!, emit);
  }

  Future<void> _onGhostInstantiated(
    InventoryCompositionListGhostInstantiated event,
    Emitter<InventoryCompositionListState> emit,
  ) async {
    if (state.parentId == null) return;

    try {
      emit(state.copyWith(status: InventoryCompositionListStatus.loading));

      await _detailInventoryItem(
        parentId: state.parentId!,
        catalogId: event.catalogChildId,
        catalogName: event.catalogChildName,
        catalogItemCode: event.catalogChildCode,
        quantity: event.requiredQuantity,
      );

      await _loadData(state.parentId!, emit);
    } catch (e) {
      emit(
        state.copyWith(
          status: InventoryCompositionListStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      emit(
        state.copyWith(
          status: InventoryCompositionListStatus.success,
          clearErrorMessage: true,
        ),
      );
    }
  }

  Future<void> _onQuantityUpdated(
    InventoryCompositionListItemQuantityUpdated event,
    Emitter<InventoryCompositionListState> emit,
  ) async {
    if (state.parentId == null) return;

    try {
      emit(state.copyWith(status: InventoryCompositionListStatus.loading));

      await _updateInventoryItem(id: event.itemId, quantity: event.newQuantity);

      await _loadData(state.parentId!, emit);
    } catch (e) {
      emit(
        state.copyWith(
          status: InventoryCompositionListStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      emit(
        state.copyWith(
          status: InventoryCompositionListStatus.success,
          clearErrorMessage: true,
        ),
      );
    }
  }

  Future<void> _loadData(
    int parentId,
    Emitter<InventoryCompositionListState> emit,
  ) async {
    try {
      final parentItem = await _getInventoryItemById(parentId);
      if (parentItem == null) {
        throw Exception('Parent inventory item not found.');
      }

      final physicalChildren = await _getInventoryItems(
        offset: 0,
        limit: 10000,
        filter: InventoryFilter(parentId: parentId),
      );

      final physicalChildrenMap = {
        for (var child in physicalChildren)
          if (child.catalogId != null) child.catalogId!: child,
      };

      final List<InventoryCompositionRow> mergedList = [];

      if (parentItem.catalogId != null) {
        final catalogChildren = await _getCatalogCompositions(
          itemId: parentItem.catalogId!,
          asParent: true,
          offset: 0,
          limit: 10000,
        );

        for (final comp in catalogChildren) {
          if (comp.child != null) {
            final actualItem = physicalChildrenMap[comp.child!.id];
            mergedList.add(
              InventoryCompositionRow(
                catalogChild: comp.child!,
                requiredQuantity: comp.quantity,
                actualItem: actualItem,
              ),
            );
            physicalChildrenMap.remove(comp.child!.id);
          }
        }
      }

      for (final explicitChild in physicalChildrenMap.values) {
        if (explicitChild.catalogRef != null) {
          mergedList.add(
            InventoryCompositionRow(
              catalogChild: explicitChild.catalogRef!,
              requiredQuantity: 0,
              actualItem: explicitChild,
            ),
          );
        } else if (explicitChild.catalogId != null) {
          final catItem = await _getCatalogItemById(explicitChild.catalogId!);
          if (catItem != null) {
            mergedList.add(
              InventoryCompositionRow(
                catalogChild: catItem,
                requiredQuantity: 0,
                actualItem: explicitChild,
              ),
            );
          }
        }
      }

      emit(
        state.copyWith(
          status: InventoryCompositionListStatus.success,
          parentItem: parentItem,
          compositions: mergedList,
          clearErrorMessage: true,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: InventoryCompositionListStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
