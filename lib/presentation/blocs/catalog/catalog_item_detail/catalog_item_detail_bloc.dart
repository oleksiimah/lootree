import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/usecases/catalog/get_catalog_item_by_id_usecase.dart';
import '../../../../domain/usecases/catalog/get_catalog_compositions_usecase.dart';
import '../../../../domain/usecases/catalog/delete_catalog_items_usecase.dart';
import '../../app_sync/app_sync_bloc.dart';
import '../../app_sync/app_sync_state.dart';
import 'catalog_item_detail_event.dart';
import 'catalog_item_detail_state.dart';

class CatalogItemDetailBloc
    extends Bloc<CatalogItemDetailEvent, CatalogItemDetailState> {
  final GetCatalogItemByIdUseCase _getItemById;
  final GetCatalogCompositionsUseCase _getCompositions;
  final DeleteCatalogItemsUseCase _deleteItemsUseCase;
  final AppSyncBloc _appSyncBloc;

  late final StreamSubscription _syncSubscription;
  int? _currentItemId;

  CatalogItemDetailBloc(
    this._getItemById,
    this._getCompositions,
    this._deleteItemsUseCase,
    this._appSyncBloc,
  ) : super(const CatalogItemDetailState()) {
    on<CatalogItemDetailFetched>(_onFetched);
    on<CatalogItemDetailRefreshed>(_onRefreshed);
    on<CatalogItemDetailExternalUpdate>(_onExternalUpdate);
    on<CatalogItemDetailDeleted>(_onDeleted);

    // Listen to global sync events to automatically update UI if this item was fetched from API
    _syncSubscription = _appSyncBloc.stream.listen((syncState) {
      if (syncState.status == AppSyncStatus.success &&
          _currentItemId != null &&
          syncState.lastSyncedItemId == _currentItemId) {
        add(CatalogItemDetailExternalUpdate());
      }
    });
  }

  Future<void> _onFetched(
    CatalogItemDetailFetched event,
    Emitter<CatalogItemDetailState> emit,
  ) async {
    _currentItemId = event.itemId;
    emit(state.copyWith(status: CatalogItemDetailStatus.loading));
    await _loadItemData(event.itemId, emit);
  }

  Future<void> _onRefreshed(
    CatalogItemDetailRefreshed event,
    Emitter<CatalogItemDetailState> emit,
  ) async {
    if (_currentItemId == null) return;
    await _loadItemData(_currentItemId!, emit);
  }

  Future<void> _onExternalUpdate(
    CatalogItemDetailExternalUpdate event,
    Emitter<CatalogItemDetailState> emit,
  ) async {
    if (_currentItemId == null) return;
    // Reload silently without throwing a full screen loading spinner
    await _loadItemData(_currentItemId!, emit);
  }

  Future<void> _onDeleted(
    CatalogItemDetailDeleted event,
    Emitter<CatalogItemDetailState> emit,
  ) async {
    if (_currentItemId == null) return;

    try {
      final results = await _deleteItemsUseCase([_currentItemId!]);
      final result = results[_currentItemId!];

      if (result == CatalogDeleteResult.deleted ||
          result == CatalogDeleteResult.archived) {
        emit(
          state.copyWith(
            deleteResult: result,
            popScreen: true, // Signal the UI to close the screen
          ),
        );
      } else {
        emit(
          state.copyWith(
            status: CatalogItemDetailStatus.failure,
            errorMessage: 'Item could not be found for deletion.',
          ),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(
          status: CatalogItemDetailStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  /// Core data loading logic separated for reuse
  Future<void> _loadItemData(
    int itemId,
    Emitter<CatalogItemDetailState> emit,
  ) async {
    try {
      final item = await _getItemById(itemId);

      if (item == null) {
        return emit(
          state.copyWith(
            status: CatalogItemDetailStatus.failure,
            errorMessage: 'Item not found.',
          ),
        );
      }

      // Fetch previews for the relationships (limit to 4 for UI preview)
      final consistsOf = await _getCompositions(
        itemId: itemId,
        asParent: true,
        offset: 0,
        limit: 4,
      );

      final partOf = await _getCompositions(
        itemId: itemId,
        asParent: false,
        offset: 0,
        limit: 4,
      );

      emit(
        state.copyWith(
          status: CatalogItemDetailStatus.success,
          item: item,
          consistsOfPreview: consistsOf,
          partOfPreview: partOf,
          clearErrorMessage: true,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: CatalogItemDetailStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  @override
  Future<void> close() {
    _syncSubscription.cancel();
    return super.close();
  }
}
