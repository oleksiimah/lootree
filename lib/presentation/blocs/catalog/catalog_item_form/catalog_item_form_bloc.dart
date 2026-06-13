import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/entities/catalog_item.dart';
import '../../../../domain/usecases/catalog/create_catalog_item_usecase.dart';
import '../../../../domain/usecases/catalog/update_catalog_item_usecase.dart';
import '../../../../domain/usecases/catalog/get_search_blueprints_usecase.dart';
import '../../../../domain/usecases/catalog/get_external_item_details_usecase.dart';
import 'catalog_item_form_event.dart';
import 'catalog_item_form_state.dart';

/// BLoC responsible for managing the state of the Create/Edit Catalog Item form.
class CatalogItemFormBloc
    extends Bloc<CatalogItemFormEvent, CatalogItemFormState> {
  final GetSearchBlueprintsUseCase _getBlueprintsUseCase;
  final CreateCatalogItemUseCase _createItemUseCase;
  final UpdateCatalogItemUseCase _updateItemUseCase;
  final GetExternalItemDetailsUseCase _getExternalDetailsUseCase;

  CatalogItemFormBloc(
    this._getBlueprintsUseCase,
    this._createItemUseCase,
    this._updateItemUseCase,
    this._getExternalDetailsUseCase,
  ) : super(const CatalogItemFormState()) {
    on<CatalogItemFormInitialized>(_onInitialized);
    on<CatalogItemFormNameChanged>(_onNameChanged);
    on<CatalogItemFormCodeChanged>(_onCodeChanged);
    on<CatalogItemFormPhotoUrlChanged>(_onPhotoUrlChanged);
    on<CatalogItemFormTagsChanged>(_onTagsChanged);
    on<CatalogItemFormPricesChanged>(_onPricesChanged);
    on<CatalogItemFormApiParameterChanged>(_onApiParameterChanged);
    on<CatalogItemFormSubmitted>(_onSubmitted);
    on<CatalogItemFormFetchDetailsRequested>(_onFetchDetailsRequested);
  }

  Future<void> _onInitialized(
    CatalogItemFormInitialized event,
    Emitter<CatalogItemFormState> emit,
  ) async {
    emit(state.copyWith(status: CatalogItemFormStatus.loading));

    try {
      final blueprints = await _getBlueprintsUseCase();

      if (event.item != null) {
        final item = event.item!;
        final Map<String, String> initialApiParams = {};
        if (item.apiQuery != null && item.apiQuery!.contains('/')) {
          final parts = item.apiQuery!.split('/');
          if (parts.length >= 2) {
            initialApiParams['item_type'] = parts[0];
            initialApiParams['item_id'] = parts[1];
          }
        }

        emit(
          state.copyWith(
            status: CatalogItemFormStatus.success,
            initialItem: item,
            name: item.name,
            itemCode: item.itemCode,
            photoUrl: item.photoUrl,
            tags: item.tags,
            defaultPurchasePrice: item.defaultPurchasePrice,
            defaultSellPrice: item.defaultSellPrice,
            blueprints: blueprints,
            dynamicApiParams: initialApiParams,
          ),
        );
      } else {
        emit(
          state.copyWith(
            status: CatalogItemFormStatus.success,
            blueprints: blueprints,
          ),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(
          status: CatalogItemFormStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void _onNameChanged(
    CatalogItemFormNameChanged event,
    Emitter<CatalogItemFormState> emit,
  ) {
    emit(state.copyWith(name: event.name));
  }

  void _onCodeChanged(
    CatalogItemFormCodeChanged event,
    Emitter<CatalogItemFormState> emit,
  ) {
    emit(state.copyWith(itemCode: event.code));
  }

  void _onPhotoUrlChanged(
    CatalogItemFormPhotoUrlChanged event,
    Emitter<CatalogItemFormState> emit,
  ) {
    emit(state.copyWith(photoUrl: event.photoUrl));
  }

  void _onTagsChanged(
    CatalogItemFormTagsChanged event,
    Emitter<CatalogItemFormState> emit,
  ) {
    emit(state.copyWith(tags: event.tags));
  }

  void _onPricesChanged(
    CatalogItemFormPricesChanged event,
    Emitter<CatalogItemFormState> emit,
  ) {
    emit(
      state.copyWith(
        defaultPurchasePrice: event.defaultPurchasePrice,
        defaultSellPrice: event.defaultSellPrice,
      ),
    );
  }

  void _onApiParameterChanged(
    CatalogItemFormApiParameterChanged event,
    Emitter<CatalogItemFormState> emit,
  ) {
    final updatedParams = Map<String, String>.from(state.dynamicApiParams);
    if (event.value.isEmpty) {
      updatedParams.remove(event.key);
    } else {
      updatedParams[event.key] = event.value;
    }
    emit(state.copyWith(dynamicApiParams: updatedParams));
  }

  Future<void> _onFetchDetailsRequested(
    CatalogItemFormFetchDetailsRequested event,
    Emitter<CatalogItemFormState> emit,
  ) async {
    final type = state.dynamicApiParams['item_type'];
    final id = state.dynamicApiParams['item_id'];

    if (type == null || type.isEmpty || id == null || id.isEmpty) {
      emit(
        state.copyWith(
          status: CatalogItemFormStatus.failure,
          errorMessage: 'Please enter both Item Type and ID to fetch details.',
        ),
      );
      emit(
        state.copyWith(
          status: CatalogItemFormStatus.success,
          clearErrorMessage: true,
        ),
      );
      return;
    }

    emit(state.copyWith(status: CatalogItemFormStatus.loading));

    try {
      final apiQuery = '$type/$id';

      final fetchedItem = await _getExternalDetailsUseCase(apiQuery);

      if (fetchedItem == null) {
        throw Exception('Item not found in the external database.');
      }

      // Merge tags
      final combinedTags = <String>{
        ...state.tags,
        ...fetchedItem.tags,
      }.toList();

      emit(
        state.copyWith(
          status: CatalogItemFormStatus.success,
          name: fetchedItem.name.isNotEmpty ? fetchedItem.name : state.name,
          photoUrl:
              (fetchedItem.photoUrl != null && fetchedItem.photoUrl!.isNotEmpty)
              ? fetchedItem.photoUrl
              : state.photoUrl,
          // Fill Item Code ONLY if it is currently empty, so we don't overwrite user's custom code
          itemCode: (state.itemCode == null || state.itemCode!.trim().isEmpty)
              ? fetchedItem.itemCode
              : state.itemCode,
          tags: combinedTags,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: CatalogItemFormStatus.failure,
          errorMessage:
              'Failed to fetch details from API. Check your ID and try again.',
        ),
      );
      emit(
        state.copyWith(
          status: CatalogItemFormStatus.success,
          clearErrorMessage: true,
        ),
      );
    }
  }

  Future<void> _onSubmitted(
    CatalogItemFormSubmitted event,
    Emitter<CatalogItemFormState> emit,
  ) async {
    if (state.name.trim().isEmpty) {
      emit(
        state.copyWith(
          status: CatalogItemFormStatus.failure,
          errorMessage: 'Name cannot be empty.',
        ),
      );
      emit(
        state.copyWith(
          status: CatalogItemFormStatus.success,
          clearErrorMessage: true,
        ),
      );
      return;
    }

    emit(state.copyWith(status: CatalogItemFormStatus.loading));

    try {
      String? apiQuery;
      final type = state.dynamicApiParams['item_type'];
      final id = state.dynamicApiParams['item_id'];

      if (type != null && type.isNotEmpty && id != null && id.isNotEmpty) {
        apiQuery = '$type/$id';
      }

      if (state.isEditing) {
        await _updateItemUseCase(
          id: state.initialItem!.id!,
          name: state.name.trim(),
          itemCode: state.itemCode?.trim(),
          photoUrl: state.photoUrl?.trim(),
          apiQuery: apiQuery,
          tags: state.tags,
          defaultPurchasePrice: state.defaultPurchasePrice,
          defaultSellPrice: state.defaultSellPrice,
        );
      } else {
        final newItem = CatalogItem(
          name: state.name.trim(),
          itemCode: state.itemCode?.trim(),
          photoUrl: state.photoUrl?.trim(),
          apiQuery: apiQuery,
          tags: state.tags,
          defaultPurchasePrice: state.defaultPurchasePrice,
          defaultSellPrice: state.defaultSellPrice,
        );
        await _createItemUseCase(item: newItem);
      }

      emit(state.copyWith(status: CatalogItemFormStatus.success));
    } catch (e) {
      emit(
        state.copyWith(
          status: CatalogItemFormStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      emit(
        state.copyWith(
          status: CatalogItemFormStatus.success,
          clearErrorMessage: true,
        ),
      );
    }
  }
}
