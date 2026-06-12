import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:lootree/presentation/blocs/app_sync/app_sync_state.dart';

import '../../../../domain/usecases/catalog/get_catalog_items_usecase.dart';
import '../../../../domain/usecases/catalog/get_catalog_item_by_id_usecase.dart';
import '../../app_sync/app_sync_bloc.dart';
import 'catalog_list_event.dart';
import 'catalog_list_state.dart';

const int _limit = 20;

/// BLoC responsible for managing the state of the Catalog list screen.
///
/// Handles pagination, pull-to-refresh, and dynamic filtering/sorting
/// using concurrency transformers to prevent redundant database queries.
class CatalogListBloc extends Bloc<CatalogListEvent, CatalogListState> {
  final GetCatalogItemsUseCase _getCatalogItems;
  final GetCatalogItemByIdUseCase _getCatalogItemById;
  final AppSyncBloc _appSyncBloc;

  late final StreamSubscription _syncSubscription;

  CatalogListBloc(
    this._getCatalogItems,
    this._getCatalogItemById,
    this._appSyncBloc,
  ) : super(const CatalogListState()) {
    on<CatalogListFetched>(_onFetched, transformer: droppable());

    on<CatalogListFilterChanged>(_onFilterChanged, transformer: restartable());

    on<CatalogListRefreshed>(_onRefreshed);

    on<CatalogListItemUpdated>(_onItemUpdated);

    on<CatalogListItemDeleted>(_onItemDeleted);

    // Subscribe to the global AppSyncBloc stream
    _syncSubscription = _appSyncBloc.stream.listen((syncState) {
      if (syncState.status == AppSyncStatus.success &&
          syncState.lastSyncedItemId != null) {
        // Check if the synced item is currently rendered on this screen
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
    // Stop if we already loaded everything
    if (state.hasReachedMax) return;

    try {
      // Initial Load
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

      // Load next page (Pagination)
      emit(state.copyWith(status: CatalogListStatus.loading));

      final items = await _getCatalogItems(
        offset: state.items.length,
        limit: _limit,
        filter: state.filter,
        sort: state.sort,
      );

      // Append new items to the existing list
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
    // Reset state to initial but keep the newly applied filters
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

    // Trigger a fresh fetch with new filters
    add(CatalogListFetched());
  }

  Future<void> _onRefreshed(
    CatalogListRefreshed event,
    Emitter<CatalogListState> emit,
  ) async {
    // Reset to initial and fetch again with current filters intact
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

  /// Point-update: Fetches just one item via UseCase and replaces it in the UI list
  Future<void> _onItemUpdated(
    CatalogListItemUpdated event,
    Emitter<CatalogListState> emit,
  ) async {
    try {
      // Fetch the fresh version of this specific item via Domain Layer
      final updatedItem = await _getCatalogItemById(event.itemId);
      if (updatedItem == null) return;

      // Find its index in the current state
      final updatedList = List.of(state.items);
      final index = updatedList.indexWhere((item) => item.id == event.itemId);

      // Replace and emit
      if (index != -1) {
        updatedList[index] = updatedItem;
        emit(state.copyWith(items: updatedList));
      }
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  @override
  Future<void> close() {
    _syncSubscription.cancel();
    return super.close();
  }

  void _onItemDeleted(
    CatalogListItemDeleted event,
    Emitter<CatalogListState> emit,
  ) {
    // Search oject index
    final index = state.items.indexWhere((item) => item.id == event.itemId);

    if (index != -1) {
      // Create list without object
      final updatedList = List.of(state.items)..removeAt(index);

      // Fix offset fot pagination
      emit(state.copyWith(items: updatedList));
    }
  }
}
