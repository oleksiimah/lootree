import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:lootree/presentation/blocs/app_sync/app_sync_state.dart';

import '../../../../domain/usecases/catalog/get_catalog_items_usecase.dart';
import '../../../../domain/usecases/catalog/get_catalog_item_by_id_usecase.dart';
import '../../../../domain/usecases/catalog/refresh_catalog_items_usecase.dart';
import '../../app_sync/app_sync_bloc.dart';
import 'catalog_list_event.dart';
import 'catalog_list_state.dart';

const int _limit = 20;

class CatalogListBloc extends Bloc<CatalogListEvent, CatalogListState> {
  final GetCatalogItemsUseCase _getCatalogItems;
  final GetCatalogItemByIdUseCase _getCatalogItemById;
  final RefreshCatalogItemsUseCase _refreshCatalogItems;
  final AppSyncBloc _appSyncBloc;

  late final StreamSubscription _syncSubscription;

  CatalogListBloc(
    this._getCatalogItems,
    this._getCatalogItemById,
    this._refreshCatalogItems,
    this._appSyncBloc,
  ) : super(const CatalogListState()) {
    on<CatalogListFetched>(_onFetched, transformer: droppable());
    on<CatalogListFilterChanged>(_onFilterChanged, transformer: restartable());
    on<CatalogListRefreshed>(_onRefreshed);
    on<CatalogListItemUpdated>(_onItemUpdated);
    on<CatalogListItemDeleted>(_onItemDeleted);

    // Mass sync event
    on<CatalogListMassSyncRequested>(
      _onMassSyncRequested,
      transformer: droppable(),
    );

    _syncSubscription = _appSyncBloc.stream.listen((syncState) {
      if (syncState.status == AppSyncStatus.success &&
          syncState.lastSyncedItemId != null) {
        final existsInList = state.items.any(
          (item) => item.id == syncState.lastSyncedItemId,
        );

        if (existsInList) {
          add(CatalogListItemUpdated(syncState.lastSyncedItemId!));
        }
      }
    });
  }

  Future<void> _onFetched(
    CatalogListFetched event,
    Emitter<CatalogListState> emit,
  ) async {
    if (state.hasReachedMax) return;

    try {
      if (state.status == CatalogListStatus.initial) {
        final items = await _getCatalogItems(
          offset: 0,
          limit: _limit,
          filter: state.filter,
          sort: state.sort,
        );

        return emit(
          state.copyWith(
            status: CatalogListStatus.success,
            items: items,
            hasReachedMax: items.length < _limit,
          ),
        );
      }

      emit(state.copyWith(status: CatalogListStatus.loading));

      final items = await _getCatalogItems(
        offset: state.items.length,
        limit: _limit,
        filter: state.filter,
        sort: state.sort,
      );

      emit(
        items.isEmpty
            ? state.copyWith(
                status: CatalogListStatus.success,
                hasReachedMax: true,
              )
            : state.copyWith(
                status: CatalogListStatus.success,
                items: List.of(state.items)..addAll(items),
                hasReachedMax: items.length < _limit,
              ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: CatalogListStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onFilterChanged(
    CatalogListFilterChanged event,
    Emitter<CatalogListState> emit,
  ) async {
    emit(
      state.copyWith(
        status: CatalogListStatus.initial,
        items: [],
        hasReachedMax: false,
        filter: event.filter ?? state.filter,
        sort: event.sort ?? state.sort,
        clearErrorMessage: true,
      ),
    );
    add(CatalogListFetched());
  }

  Future<void> _onRefreshed(
    CatalogListRefreshed event,
    Emitter<CatalogListState> emit,
  ) async {
    emit(
      state.copyWith(
        status: CatalogListStatus.initial,
        items: [],
        hasReachedMax: false,
        clearErrorMessage: true,
      ),
    );
    add(CatalogListFetched());
  }

  Future<void> _onMassSyncRequested(
    CatalogListMassSyncRequested event,
    Emitter<CatalogListState> emit,
  ) async {
    if (state.items.isEmpty) return;

    // Briefly show the loading spinner
    emit(state.copyWith(status: CatalogListStatus.loading));

    try {
      // Run the domain usecase on all currently loaded items
      await _refreshCatalogItems(state.items);

      // Reload the screen completely to show fresh data
      add(CatalogListRefreshed());
    } catch (e) {
      emit(
        state.copyWith(
          status: CatalogListStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      // Revert back to success so list remains visible despite error
      emit(
        state.copyWith(
          status: CatalogListStatus.success,
          clearErrorMessage: true,
        ),
      );
    }
  }

  Future<void> _onItemUpdated(
    CatalogListItemUpdated event,
    Emitter<CatalogListState> emit,
  ) async {
    try {
      final updatedItem = await _getCatalogItemById(event.itemId);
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
    CatalogListItemDeleted event,
    Emitter<CatalogListState> emit,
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
