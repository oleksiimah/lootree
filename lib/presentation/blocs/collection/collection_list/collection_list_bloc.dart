import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:lootree/domain/entities/catalog_item.dart';
import 'package:lootree/domain/entities/collection_node.dart';

import '../../../../domain/usecases/collection/get_collection_nodes_usecase.dart';
import '../../../../domain/usecases/collection/get_collection_node_by_id_usecase.dart';
import '../../../../domain/usecases/catalog/get_catalog_item_by_id_usecase.dart';
import '../../app_sync/app_sync_bloc.dart';
import '../../app_sync/app_sync_state.dart';
import 'collection_list_event.dart';
import 'collection_list_state.dart';

const int _limit = 20;

/// BLoC responsible for managing the state of the Collection List screen.
/// Supports root views, folder-nested views, and catalog-filtered views.
class CollectionListBloc
    extends Bloc<CollectionListEvent, CollectionListState> {
  final GetCollectionNodesUseCase _getCollectionNodes;
  final GetCollectionNodeByIdUseCase _getNodeById;
  final GetCatalogItemByIdUseCase _getCatalogItemById;
  final AppSyncBloc _appSyncBloc;

  late final StreamSubscription _syncSubscription;

  CollectionListBloc(
    this._getCollectionNodes,
    this._getNodeById,
    this._getCatalogItemById,
    this._appSyncBloc,
  ) : super(const CollectionListState()) {
    on<CollectionListFetched>(_onFetched, transformer: droppable());
    on<CollectionListFilterChanged>(
      _onFilterChanged,
      transformer: restartable(),
    );
    on<CollectionListRefreshed>(_onRefreshed);
    on<CollectionListNodeUpdated>(_onNodeUpdated);
    on<CollectionListNodeDeleted>(_onNodeDeleted);

    // Listen to global sync events to automatically update UI if catalog items sync
    _syncSubscription = _appSyncBloc.stream.listen((syncState) {
      if (syncState.status == AppSyncStatus.success &&
          syncState.lastSyncedItemId != null) {
        final affectedNodes = state.nodes
            .where(
              (node) =>
                  node.catalogId == syncState.lastSyncedItemId ||
                  node.catalogRef?.id == syncState.lastSyncedItemId,
            )
            .toList();

        for (final node in affectedNodes) {
          if (node.id != null) {
            add(CollectionListNodeUpdated(node.id!));
          }
        }
      }
    });
  }

  Future<void> _onFetched(
    CollectionListFetched event,
    Emitter<CollectionListState> emit,
  ) async {
    if (state.hasReachedMax) return;

    try {
      if (state.status == CollectionListStatus.initial) {
        // Pre-load contextual metadata (Parent Folder or Linked Catalog Item)
        CollectionNode? contextualParent;
        CatalogItem? contextualCatalog;

        if (state.filter.currentRootId != null) {
          contextualParent = await _getNodeById(state.filter.currentRootId!);
        }
        if (state.filter.catalogId != null) {
          contextualCatalog = await _getCatalogItemById(
            state.filter.catalogId!,
          );
        }

        final nodes = await _getCollectionNodes(
          offset: 0,
          limit: _limit,
          filter: state.filter,
          sort: state.sort,
        );

        return emit(
          state.copyWith(
            status: CollectionListStatus.success,
            nodes: nodes,
            parentNode: contextualParent,
            catalogItem: contextualCatalog,
            hasReachedMax: nodes.length < _limit,
          ),
        );
      }

      emit(state.copyWith(status: CollectionListStatus.loading));

      final nodes = await _getCollectionNodes(
        offset: state.nodes.length,
        limit: _limit,
        filter: state.filter,
        sort: state.sort,
      );

      emit(
        nodes.isEmpty
            ? state.copyWith(
                status: CollectionListStatus.success,
                hasReachedMax: true,
              )
            : state.copyWith(
                status: CollectionListStatus.success,
                nodes: List.of(state.nodes)..addAll(nodes),
                hasReachedMax: nodes.length < _limit,
              ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: CollectionListStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onFilterChanged(
    CollectionListFilterChanged event,
    Emitter<CollectionListState> emit,
  ) async {
    emit(
      state.copyWith(
        status: CollectionListStatus.initial,
        nodes: [],
        hasReachedMax: false,
        filter: event.filter ?? state.filter,
        sort: event.sort ?? state.sort,
        clearErrorMessage: true,
      ),
    );
    add(CollectionListFetched());
  }

  Future<void> _onRefreshed(
    CollectionListRefreshed event,
    Emitter<CollectionListState> emit,
  ) async {
    emit(
      state.copyWith(
        status: CollectionListStatus.initial,
        nodes: [],
        hasReachedMax: false,
        clearErrorMessage: true,
      ),
    );
    add(CollectionListFetched());
  }

  Future<void> _onNodeUpdated(
    CollectionListNodeUpdated event,
    Emitter<CollectionListState> emit,
  ) async {
    try {
      final updatedNode = await _getNodeById(event.nodeId);
      if (updatedNode == null) return;

      final updatedList = List.of(state.nodes);
      final index = updatedList.indexWhere((node) => node.id == event.nodeId);

      if (index != -1) {
        updatedList[index] = updatedNode;
        emit(state.copyWith(nodes: updatedList));
      }
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  void _onNodeDeleted(
    CollectionListNodeDeleted event,
    Emitter<CollectionListState> emit,
  ) {
    final index = state.nodes.indexWhere((node) => node.id == event.nodeId);
    if (index != -1) {
      final updatedList = List.of(state.nodes)..removeAt(index);
      emit(state.copyWith(nodes: updatedList));
    }
  }

  @override
  Future<void> close() {
    _syncSubscription.cancel();
    return super.close();
  }
}
