import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/usecases/catalog/sync_external_item_usecase.dart';
import '../../../../domain/usecases/catalog/import_new_catalog_items_usecase.dart';
import 'app_sync_event.dart';
import 'app_sync_state.dart';

/// Global BLoC responsible for synchronizing items from the external API to the local DB.
class AppSyncBloc extends Bloc<AppSyncEvent, AppSyncState> {
  final SyncExternalItemUseCase _syncUseCase;
  final ImportNewCatalogItemsUseCase _importNewItemsUseCase;

  AppSyncBloc(this._syncUseCase, this._importNewItemsUseCase)
    : super(const AppSyncState()) {
    on<SyncItemRequested>(_onSyncRequested);
    on<DiscoverItemsRequested>(_onDiscoverRequested);
  }

  Future<void> _onSyncRequested(
    SyncItemRequested event,
    Emitter<AppSyncState> emit,
  ) async {
    emit(
      AppSyncState(
        status: AppSyncStatus.inProgress,
        currentApiQuery: event.apiQuery,
      ),
    );

    try {
      // Execute the heavy network operation and DB saving
      final itemId = await _syncUseCase(event.apiQuery);

      if (itemId != null) {
        emit(
          AppSyncState(
            status: AppSyncStatus.success,
            currentApiQuery: event.apiQuery,
            lastSyncedItemId: itemId,
          ),
        );
      } else {
        emit(
          AppSyncState(
            status: AppSyncStatus.failure,
            currentApiQuery: event.apiQuery,
            errorMessage: 'Item not found on the external service.',
          ),
        );
      }
    } catch (e) {
      emit(
        AppSyncState(
          status: AppSyncStatus.failure,
          currentApiQuery: event.apiQuery,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onDiscoverRequested(
    DiscoverItemsRequested event,
    Emitter<AppSyncState> emit,
  ) async {
    emit(const AppSyncState(status: AppSyncStatus.inProgress));

    try {
      await _importNewItemsUseCase(
        itemType: event.itemType,
        themeId: event.themeId,
      );

      emit(const AppSyncState(status: AppSyncStatus.success));
    } catch (e) {
      emit(
        AppSyncState(status: AppSyncStatus.failure, errorMessage: e.toString()),
      );
    }
  }
}
