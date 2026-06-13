import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../domain/entities/enums.dart';
import '../../../../domain/entities/inventory_item.dart';
import '../../../../domain/repositories/inventory_repository.dart';
import '../../blocs/inventory/inventory_list/inventory_list_bloc.dart';
import '../../blocs/inventory/inventory_list/inventory_list_event.dart';
import '../../blocs/inventory/inventory_list/inventory_list_state.dart';
import '../../widgets/inventory/inventory_filter_bottom_sheet.dart';
import '../../widgets/common/infinite_scroll_view.dart';
import '../../widgets/common/base_grid_card.dart';
import '../../widgets/common/base_list_card.dart';

/// Main screen for displaying the inventory items.
/// Adapts dynamically whether it's the root inventory or a filtered nested view.
class InventoryScreen extends StatefulWidget {
  // If true, we display a Scaffold with AppBar. If false, it's inside the MainScaffold.
  final bool isNestedView;
  final String? title;

  const InventoryScreen({super.key, this.isNestedView = false, this.title});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  bool _isGrid = true;
  Timer? _debounce;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<InventoryListBloc>().add(InventoryListFetched());
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _onRefresh() async {
    final bloc = context.read<InventoryListBloc>();
    // Swipe-to-refresh always fetches locally from DB.
    // API sync is explicitly triggered via the menu.
    bloc.add(InventoryListRefreshed());

    await bloc.stream.firstWhere(
      (state) => state.status != InventoryListStatus.loading,
    );
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      final currentState = context.read<InventoryListBloc>().state;

      final newFilter = InventoryFilter(
        searchQuery: query,
        tags: currentState.filter.tags,
        hasPhoto: currentState.filter.hasPhoto,
        isCatalogArchived: currentState.filter.isCatalogArchived,
        isRootNode: currentState.filter.isRootNode,
        catalogId: currentState.filter.catalogId,
        collectionId: currentState.filter.collectionId,
        parentId: currentState.filter.parentId,
        statuses: currentState.filter.statuses,
        isComplete: currentState.filter.isComplete,
        minActualPurchasePrice: currentState.filter.minActualPurchasePrice,
        maxActualPurchasePrice: currentState.filter.maxActualPurchasePrice,
        minActualSellPrice: currentState.filter.minActualSellPrice,
        maxActualSellPrice: currentState.filter.maxActualSellPrice,
        minCreatedAt: currentState.filter.minCreatedAt,
        maxCreatedAt: currentState.filter.maxCreatedAt,
        minUpdatedAt: currentState.filter.minUpdatedAt,
        maxUpdatedAt: currentState.filter.maxUpdatedAt,
      );

      context.read<InventoryListBloc>().add(
        InventoryListFilterChanged(filter: newFilter),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final content = Column(
      children: [
        _buildToolbar(),
        Expanded(
          child: BlocBuilder<InventoryListBloc, InventoryListState>(
            builder: (context, state) {
              if (state.status == InventoryListStatus.initial ||
                  (state.status == InventoryListStatus.loading &&
                      state.items.isEmpty)) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state.status == InventoryListStatus.failure &&
                  state.items.isEmpty) {
                return Center(
                  child: Text(
                    state.errorMessage ?? 'An unexpected error occurred.',
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: _onRefresh,
                child: InfiniteScrollView<InventoryItem>(
                  items: state.items,
                  hasReachedMax: state.hasReachedMax,
                  isGrid: _isGrid,
                  emptyWidget: const Center(
                    child: Text('No inventory items found.'),
                  ),
                  onLoadMore: () {
                    context.read<InventoryListBloc>().add(
                      InventoryListFetched(),
                    );
                  },
                  itemBuilder: (context, item) {
                    if (_isGrid) {
                      return _buildGridCard(item);
                    } else {
                      return _buildListCard(item);
                    }
                  },
                ),
              );
            },
          ),
        ),
      ],
    );

    if (widget.isNestedView) {
      return Scaffold(
        appBar: AppBar(
          title: Text(
            widget.title ?? 'Inventory Details',
            style: const TextStyle(fontSize: 18),
          ),
        ),
        body: SafeArea(child: content),
      );
    }

    return content;
  }

  Widget _buildToolbar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        children: [
          IconButton(
            icon: Icon(_isGrid ? Icons.view_list : Icons.grid_view),
            onPressed: () {
              setState(() {
                _isGrid = !_isGrid;
              });
            },
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Search inventory...',
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                prefixIcon: const Icon(Icons.search, size: 20),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey.shade200,
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              final currentState = context.read<InventoryListBloc>().state;
              InventoryFilterBottomSheet.show(
                context,
                currentFilter: currentState.filter,
                currentSort: currentState.sort,
                onFilterChanged: (newFilter, newSort) {
                  final mergedFilter = InventoryFilter(
                    searchQuery: currentState.filter.searchQuery,
                    tags: newFilter.tags,
                    hasPhoto: newFilter.hasPhoto,
                    isCatalogArchived: newFilter.isCatalogArchived,
                    isRootNode: currentState.filter.isRootNode,
                    catalogId: currentState.filter.catalogId,
                    collectionId: currentState.filter.collectionId,
                    parentId: currentState.filter.parentId,
                    statuses: newFilter.statuses,
                    isComplete: newFilter.isComplete,
                    minActualPurchasePrice: newFilter.minActualPurchasePrice,
                    maxActualPurchasePrice: newFilter.maxActualPurchasePrice,
                    minActualSellPrice: newFilter.minActualSellPrice,
                    maxActualSellPrice: newFilter.maxActualSellPrice,
                    minCreatedAt: newFilter.minCreatedAt,
                    maxCreatedAt: newFilter.maxCreatedAt,
                    minUpdatedAt: newFilter.minUpdatedAt,
                    maxUpdatedAt: newFilter.maxUpdatedAt,
                  );

                  context.read<InventoryListBloc>().add(
                    InventoryListFilterChanged(
                      filter: mergedFilter,
                      sort: newSort,
                    ),
                  );
                },
              );
            },
          ),

          // Domain Rule: Adapt menu based on context
          BlocBuilder<InventoryListBloc, InventoryListState>(
            builder: (context, state) {
              final isRootNode =
                  state.filter.isRootNode == true ||
                  (state.filter.parentId == null &&
                      state.filter.catalogId == null &&
                      state.filter.collectionId == null);

              final canLinkExisting =
                  state.filter.parentId != null ||
                  state.filter.collectionId != null;

              return PopupMenuButton<String>(
                icon: Icon(
                  isRootNode ? Icons.more_vert : Icons.add_circle_outline,
                  size: 28,
                ),
                offset: const Offset(0, 40),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                onSelected: (value) {
                  if (value == 'sync_all') {
                    context.read<InventoryListBloc>().add(
                      InventoryListMassSyncRequested(),
                    );
                  } else if (value == 'create_new') {
                    context.push(
                      Uri(
                        path: '/inventory-form',
                        queryParameters: {
                          if (state.filter.catalogId != null)
                            'catalogId': state.filter.catalogId.toString(),
                          if (state.filter.collectionId != null)
                            'collectionId': state.filter.collectionId
                                .toString(),
                          if (state.filter.parentId != null)
                            'parentId': state.filter.parentId.toString(),
                        },
                      ).toString(),
                    );
                  } else if (value == 'add_existing') {
                    // TODO: Navigate to selection screen
                  }
                },
                itemBuilder: (context) => [
                  if (!isRootNode)
                    const PopupMenuItem(
                      value: 'create_new',
                      child: Row(
                        children: [
                          Icon(Icons.add, size: 20),
                          SizedBox(width: 12),
                          Text('Create New Item'),
                        ],
                      ),
                    ),
                  if (canLinkExisting)
                    const PopupMenuItem(
                      value: 'add_existing',
                      child: Row(
                        children: [
                          Icon(Icons.link, size: 20),
                          SizedBox(width: 12),
                          Text('Link Existing Item'),
                        ],
                      ),
                    ),
                  const PopupMenuItem(
                    value: 'sync_all',
                    child: Row(
                      children: [
                        Icon(Icons.sync, size: 20),
                        SizedBox(width: 12),
                        Text('Sync Displayed Items'),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  // ==========================================
  // CARD BUILDERS
  // ==========================================

  Widget _buildGridCard(InventoryItem item) {
    return BaseGridCard(
      title: item.catalogName ?? 'Unknown Item',
      imageUrl: item.catalogRef?.photoUrl,
      isArchived: item.catalogRef?.isArchived ?? false,
      subtitleArea: _buildStatusArea(item),
      topLeftOverlay: _buildGridTopLeftOverlay(item),
      onTap: () {
        context.push('/inventory-detail/${item.id}');
      },
    );
  }

  Widget _buildListCard(InventoryItem item) {
    return BaseListCard(
      title: item.catalogName ?? 'Unknown Item',
      imageUrl: item.catalogRef?.photoUrl,
      isArchived: item.catalogRef?.isArchived ?? false,
      subtitleArea: _buildStatusArea(item),
      trailingArea: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (item.catalogItemCode != null && item.catalogItemCode!.isNotEmpty)
            Text(
              item.catalogItemCode!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.bold,
              ),
            ),
          const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (item.conditionNotes != null &&
                  item.conditionNotes!.isNotEmpty) ...[
                const Icon(
                  Icons.sticky_note_2,
                  size: 16,
                  color: Colors.black87,
                ),
                const SizedBox(width: 4),
              ],
              if (!item.isComplete) ...[
                const Icon(
                  Icons.extension_off,
                  size: 16,
                  color: Colors.black87,
                ),
                const SizedBox(width: 4),
              ],
              Text(
                '${item.quantity} pcs.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ],
      ),
      onTap: () {
        context.push('/inventory-detail/${item.id}');
      },
    );
  }

  Widget _buildGridTopLeftOverlay(InventoryItem item) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Quantity Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.65),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            'x${item.quantity}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        // Puzzle Icon (Incomplete)
        if (!item.isComplete) ...[
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.65),
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Icon(
              Icons.extension_off,
              size: 14,
              color: Colors.white,
            ),
          ),
        ],
        // Notes Icon
        if (item.conditionNotes != null && item.conditionNotes!.isNotEmpty) ...[
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.65),
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Icon(
              Icons.sticky_note_2,
              size: 14,
              color: Colors.white,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildStatusArea(InventoryItem item) {
    if (item.status == null) return const SizedBox.shrink();

    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          color: _getStatusColor(item.status!),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          _getStatusText(item.status!),
          style: const TextStyle(fontSize: 10, color: Colors.white),
        ),
      ),
    );
  }

  String _getStatusText(LifecycleStatus status) {
    switch (status) {
      case LifecycleStatus.inTransit:
        return 'In Transit';
      case LifecycleStatus.inStock:
        return 'In Stock';
      case LifecycleStatus.forSale:
        return 'For Sale';
      case LifecycleStatus.reserved:
        return 'Reserved';
      case LifecycleStatus.sold:
        return 'Sold';
    }
  }

  Color _getStatusColor(LifecycleStatus status) {
    switch (status) {
      case LifecycleStatus.inTransit:
        return Colors.blue.shade400;
      case LifecycleStatus.inStock:
        return Colors.green.shade600;
      case LifecycleStatus.forSale:
        return Colors.purple.shade400;
      case LifecycleStatus.reserved:
        return Colors.orange.shade600;
      case LifecycleStatus.sold:
        return Colors.grey.shade600;
    }
  }
}
