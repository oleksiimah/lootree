import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';

import '../../../../domain/usecases/catalog/get_catalog_compositions_usecase.dart';
import 'catalog_composition_list_event.dart';
import 'catalog_composition_list_state.dart';

const int _limit = 20;

/// BLoC responsible for managing the state of the composition list screen (parents or children).
class CatalogCompositionListBloc
    extends Bloc<CatalogCompositionListEvent, CatalogCompositionListState> {
  final GetCatalogCompositionsUseCase _getCompositionsUseCase;

  final int itemId;
  final bool asParent;

  CatalogCompositionListBloc(
    this._getCompositionsUseCase, {
    required this.itemId,
    required this.asParent,
  }) : super(const CatalogCompositionListState()) {
    on<CatalogCompositionListFetched>(_onFetched, transformer: droppable());
    on<CatalogCompositionListFilterChanged>(
      _onFilterChanged,
      transformer: restartable(),
    );
    on<CatalogCompositionListRefreshed>(_onRefreshed);

    on<CatalogCompositionRemoved>(_onCompositionRemoved);
    on<CatalogCompositionQuantityUpdated>(_onQuantityUpdated);
  }

  Future<void> _onFetched(
    CatalogCompositionListFetched event,
    Emitter<CatalogCompositionListState> emit,
  ) async {
    if (state.hasReachedMax) return;

    try {
      if (state.status == CatalogCompositionListStatus.initial) {
        final compositions = await _getCompositionsUseCase(
          itemId: itemId,
          asParent: asParent,
          offset: 0,
          limit: _limit,
          filter: state.filter,
          sort: state.sort,
        );

        return emit(
          state.copyWith(
            status: CatalogCompositionListStatus.success,
            compositions: compositions,
            hasReachedMax: compositions.length < _limit,
          ),
        );
      }

      emit(state.copyWith(status: CatalogCompositionListStatus.loading));

      final compositions = await _getCompositionsUseCase(
        itemId: itemId,
        asParent: asParent,
        offset: state.compositions.length,
        limit: _limit,
        filter: state.filter,
        sort: state.sort,
      );

      emit(
        compositions.isEmpty
            ? state.copyWith(
                status: CatalogCompositionListStatus.success,
                hasReachedMax: true,
              )
            : state.copyWith(
                status: CatalogCompositionListStatus.success,
                compositions: List.of(state.compositions)..addAll(compositions),
                hasReachedMax: compositions.length < _limit,
              ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: CatalogCompositionListStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onFilterChanged(
    CatalogCompositionListFilterChanged event,
    Emitter<CatalogCompositionListState> emit,
  ) async {
    emit(
      state.copyWith(
        status: CatalogCompositionListStatus.initial,
        compositions: [],
        hasReachedMax: false,
        filter: event.filter ?? state.filter,
        sort: event.sort ?? state.sort,
        clearErrorMessage: true,
      ),
    );

    add(CatalogCompositionListFetched());
  }

  Future<void> _onRefreshed(
    CatalogCompositionListRefreshed event,
    Emitter<CatalogCompositionListState> emit,
  ) async {
    emit(
      state.copyWith(
        status: CatalogCompositionListStatus.initial,
        compositions: [],
        hasReachedMax: false,
        clearErrorMessage: true,
      ),
    );

    add(CatalogCompositionListFetched());
  }

  void _onCompositionRemoved(
    CatalogCompositionRemoved event,
    Emitter<CatalogCompositionListState> emit,
  ) {
    final index = state.compositions.indexWhere(
      (c) => c.id == event.compositionId,
    );
    if (index != -1) {
      final updatedList = List.of(state.compositions)..removeAt(index);
      emit(state.copyWith(compositions: updatedList));
    }
  }

  void _onQuantityUpdated(
    CatalogCompositionQuantityUpdated event,
    Emitter<CatalogCompositionListState> emit,
  ) {
    final index = state.compositions.indexWhere(
      (c) => c.id == event.compositionId,
    );
    if (index != -1) {
      final updatedList = List.of(state.compositions);
      final oldComp = updatedList[index];

      updatedList[index] = oldComp.updateQuantity(event.newQuantity);
      emit(state.copyWith(compositions: updatedList));
    }
  }
}
