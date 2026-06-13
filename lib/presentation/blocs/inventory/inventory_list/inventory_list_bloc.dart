import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';

import '../../../../domain/usecases/inventory/get_inventory_items_usecase.dart';
import '../../../../domain/usecases/inventory/get_inventory_item_by_id_usecase.dart';
import '../../../../domain/usecases/inventory/refresh_inventory_catalog_data_usecase.dart';
import '../../app_sync/app_sync_bloc.dart';
import '../../app_sync/app_sync_state.dart';
import 'inventory_list_event.dart';
import 'inventory_list_state.dart';

const int _limit = 20;

/// BLoC responsible for managing the state of the Inventory List screen.
/// Designed to be highly reusable for root views, parent-nested views, or collection-nested views.
class InventoryListBloc extends Bloc<InventoryListEvent, InventoryListState> {
  final GetInventoryItemsUseCase _getInventoryItems;
  final GetInventoryItemByIdUseCase _getInventoryItemById;
  final RefreshInventoryCatalogDataUseCase _refreshInventoryCatalogData;
  final AppSyncBloc _appSyncBloc;

  late final StreamSubscription _syncSubscription;

  InventoryListBloc(
    this._getInventoryItems,
    this._getInventoryItemById,
    this._refreshInventoryCatalogData,
    this._appSyncBloc,
  ) : super(const InventoryListState()) {
    on<InventoryListFetched>(_onFetched, transformer: droppable());
    on<InventoryListFilterChanged>(
      _onFilterChanged,
      transformer: restartable(),
    );
    on<InventoryListRefreshed>(_onRefreshed);
    on<InventoryListItemUpdated>(_onItemUpdated);
    on<InventoryListItemDeleted>(_onItemDeleted);

    on<InventoryListMassSyncRequested>(
      _onMassSyncRequested,
      transformer: droppable(),
    );

    // Listen to global sync events to update local inventory UI
    // if the underlying catalog item data (names, prices, photos) changes.
    _syncSubscription = _appSyncBloc.stream.listen((syncState) {
      if (syncState.status == AppSyncStatus.success &&
          syncState.lastSyncedItemId != null) {
        // Find all inventory items that rely on this catalog ID and update them
        final affectedItems = state.items
            .where((item) => item.catalogId == syncState.lastSyncedItemId)
            .toList();

        for (final item in affectedItems) {
          if (item.id != null) {
            add(InventoryListItemUpdated(item.id!));
          }
        }
      }
    });
  }

  Future<void> _onFetched(
    InventoryListFetched event,
    Emitter<InventoryListState> emit,
  ) async {
    if (state.hasReachedMax) return;

    try {
      if (state.status == InventoryListStatus.initial) {
        final items = await _getInventoryItems(
          offset: 0,
          limit: _limit,
          filter: state.filter,
          sort: state.sort,
        );

        return emit(
          state.copyWith(
            status: InventoryListStatus.success,
            items: items,
            hasReachedMax: items.length < _limit,
          ),
        );
      }

      emit(state.copyWith(status: InventoryListStatus.loading));

      final items = await _getInventoryItems(
        offset: state.items.length,
        limit: _limit,
        filter: state.filter,
        sort: state.sort,
      );

      emit(
        items.isEmpty
            ? state.copyWith(
                status: InventoryListStatus.success,
                hasReachedMax: true,
              )
            : state.copyWith(
                status: InventoryListStatus.success,
                items: List.of(state.items)..addAll(items),
                hasReachedMax: items.length < _limit,
              ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: InventoryListStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onFilterChanged(
    InventoryListFilterChanged event,
    Emitter<InventoryListState> emit,
  ) async {
    emit(
      state.copyWith(
        status: InventoryListStatus.initial,
        items: [],
        hasReachedMax: false,
        filter: event.filter ?? state.filter,
        sort: event.sort ?? state.sort,
        clearErrorMessage: true,
      ),
    );
    add(InventoryListFetched());
  }

  Future<void> _onRefreshed(
    InventoryListRefreshed event,
    Emitter<InventoryListState> emit,
  ) async {
    emit(
      state.copyWith(
        status: InventoryListStatus.initial,
        items: [],
        hasReachedMax: false,
        clearErrorMessage: true,
      ),
    );
    add(InventoryListFetched());
  }

  Future<void> _onMassSyncRequested(
    InventoryListMassSyncRequested event,
    Emitter<InventoryListState> emit,
  ) async {
    if (state.items.isEmpty) return;

    emit(state.copyWith(status: InventoryListStatus.loading));

    try {
      // Use the context of the current filter to know what to sync
      await _refreshInventoryCatalogData(
        parentId: state.filter.parentId,
        collectionId: state.filter.collectionId,
      );

      add(InventoryListRefreshed());
    } catch (e) {
      emit(
        state.copyWith(
          status: InventoryListStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      emit(
        state.copyWith(
          status: InventoryListStatus.success,
          clearErrorMessage: true,
        ),
      );
    }
  }

  Future<void> _onItemUpdated(
    InventoryListItemUpdated event,
    Emitter<InventoryListState> emit,
  ) async {
    try {
      final updatedItem = await _getInventoryItemById(event.itemId);
      if (updatedItem == null) return;

      final updatedList = List.of(state.items);
      final index = updatedList.indexWhere((item) => item.id == event.itemId);

      if (index != -1) {
        updatedList[index] = updatedItem;
        emit(state.copyWith(items: updatedList));
      }
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  void _onItemDeleted(
    InventoryListItemDeleted event,
    Emitter<InventoryListState> emit,
  ) {
    final index = state.items.indexWhere((item) => item.id == event.itemId);
    if (index != -1) {
      final updatedList = List.of(state.items)..removeAt(index);
      emit(state.copyWith(items: updatedList));
    }
  }

  @override
  Future<void> close() {
    _syncSubscription.cancel();
    return super.close();
  }
}
