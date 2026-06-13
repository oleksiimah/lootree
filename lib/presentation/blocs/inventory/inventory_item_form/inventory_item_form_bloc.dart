import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lootree/domain/entities/enums.dart';

import '../../../../domain/usecases/catalog/get_catalog_item_by_id_usecase.dart';
import '../../../../domain/usecases/inventory/create_inventory_item_usecase.dart';
import '../../../../domain/usecases/inventory/get_inventory_item_by_id_usecase.dart';
import '../../../../domain/usecases/inventory/update_inventory_item_usecase.dart';
import 'inventory_item_form_event.dart';
import 'inventory_item_form_state.dart';

class InventoryItemFormBloc
    extends Bloc<InventoryItemFormEvent, InventoryItemFormState> {
  final GetInventoryItemByIdUseCase _getInventoryItemUseCase;
  final GetCatalogItemByIdUseCase _getCatalogItemUseCase;
  final CreateInventoryItemUseCase _createItemUseCase;
  final UpdateInventoryItemUseCase _updateItemUseCase;

  InventoryItemFormBloc(
    this._getInventoryItemUseCase,
    this._getCatalogItemUseCase,
    this._createItemUseCase,
    this._updateItemUseCase,
  ) : super(const InventoryItemFormState()) {
    on<InventoryItemFormInitialized>(_onInitialized);
    on<InventoryItemFormQuantityChanged>(_onQuantityChanged);
    on<InventoryItemFormStatusChanged>(_onStatusChanged);
    on<InventoryItemFormPricesChanged>(_onPricesChanged);
    on<InventoryItemFormNotesChanged>(_onNotesChanged);
    on<InventoryItemFormCompletenessChanged>(_onCompletenessChanged);
    on<InventoryItemFormSubmitted>(_onSubmitted);
  }

  Future<void> _onInitialized(
    InventoryItemFormInitialized event,
    Emitter<InventoryItemFormState> emit,
  ) async {
    emit(state.copyWith(status: InventoryItemFormStatus.loading));

    try {
      if (event.inventoryId != null) {
        final item = await _getInventoryItemUseCase(event.inventoryId!);
        if (item == null) throw Exception('Inventory item not found.');

        final catalogItem = item.catalogId != null
            ? await _getCatalogItemUseCase(item.catalogId!)
            : null;

        emit(
          state.copyWith(
            status: InventoryItemFormStatus.success,
            initialItem: item,
            catalogItem: catalogItem,
            quantity: item.quantity,
            lifecycleStatus: item.status,
            actualPurchasePrice: item.actualPurchasePrice,
            actualSellPrice: item.actualSellPrice,
            conditionNotes: item.conditionNotes ?? '',
            isComplete: item.isComplete,
          ),
        );
      } else {
        if (event.catalogId == null) {
          throw Exception(
            'A catalog ID is required to create an inventory item.',
          );
        }

        final catalogItem = await _getCatalogItemUseCase(event.catalogId!);
        if (catalogItem == null)
          throw Exception('Associated catalog item not found.');

        emit(
          state.copyWith(
            status: InventoryItemFormStatus.success,
            catalogItem: catalogItem,
            catalogId: event.catalogId,
            collectionId: event.collectionId,
            parentId: event.parentId,
            actualPurchasePrice: catalogItem.defaultPurchasePrice,
            actualSellPrice: catalogItem.defaultSellPrice,
            isComplete: true, // New items are complete by default
          ),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(
          status: InventoryItemFormStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void _onQuantityChanged(
    InventoryItemFormQuantityChanged event,
    Emitter<InventoryItemFormState> emit,
  ) {
    emit(state.copyWith(quantity: event.quantity));
  }

  void _onStatusChanged(
    InventoryItemFormStatusChanged event,
    Emitter<InventoryItemFormState> emit,
  ) {
    emit(
      state.copyWith(
        lifecycleStatus: event.status,
        clearStatus: event.status == null,
      ),
    );
  }

  void _onPricesChanged(
    InventoryItemFormPricesChanged event,
    Emitter<InventoryItemFormState> emit,
  ) {
    emit(
      state.copyWith(
        actualPurchasePrice: event.actualPurchasePrice,
        actualSellPrice: event.actualSellPrice,
      ),
    );
  }

  void _onNotesChanged(
    InventoryItemFormNotesChanged event,
    Emitter<InventoryItemFormState> emit,
  ) {
    emit(state.copyWith(conditionNotes: event.notes));
  }

  void _onCompletenessChanged(
    InventoryItemFormCompletenessChanged event,
    Emitter<InventoryItemFormState> emit,
  ) {
    emit(state.copyWith(isComplete: event.isComplete));
  }

  Future<void> _onSubmitted(
    InventoryItemFormSubmitted event,
    Emitter<InventoryItemFormState> emit,
  ) async {
    emit(state.copyWith(status: InventoryItemFormStatus.loading));

    try {
      if (state.isEditing) {
        await _updateItemUseCase(
          id: state.initialItem!.id!,
          quantity: state.quantity,
          status: state.lifecycleStatus,
          setStatusToNull: state.lifecycleStatus == null,
          actualPurchasePrice: state.actualPurchasePrice,
          actualSellPrice: state.actualSellPrice,
          conditionNotes: state.conditionNotes.trim().isEmpty
              ? null
              : state.conditionNotes.trim(),
          isComplete: state.isComplete,
        );
      } else {
        await _createItemUseCase(
          catalogId: state.catalogId!,
          catalogName: state.catalogItem!.name,
          catalogItemCode: state.catalogItem!.itemCode,
          collectionId: state.collectionId,
          parentId: state.parentId,
          quantity: state.quantity,
          status: state.lifecycleStatus,
          actualPurchasePrice: state.actualPurchasePrice,
          actualSellPrice: state.actualSellPrice,
          // Domain's InventoryItem creates as 'isComplete = true' by default
        );
      }

      emit(state.copyWith(status: InventoryItemFormStatus.success));
    } catch (e) {
      emit(
        state.copyWith(
          status: InventoryItemFormStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      emit(
        state.copyWith(
          status: InventoryItemFormStatus.success,
          clearErrorMessage: true,
        ),
      );
    }
  }
}
