import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lootree/domain/repositories/catalog_repository.dart';
import 'package:lootree/presentation/blocs/app_sync/app_sync_bloc.dart';
import 'package:lootree/presentation/blocs/app_sync/app_sync_event.dart';

import '../../blocs/catalog/catalog_list/catalog_list_bloc.dart';
import '../../blocs/catalog/catalog_list/catalog_list_event.dart';
import '../../blocs/catalog/catalog_list/catalog_list_state.dart';
import '../../widgets/catalog/catalog_filter_bottom_sheet.dart';
import '../../widgets/common/infinite_scroll_view.dart';
import '../../widgets/common/base_grid_card.dart';
import '../../widgets/common/base_list_card.dart';
import '../../../../domain/entities/catalog_item.dart';

/// Main screen for displaying the catalog items.
/// Connects the BLoC state to the generic InfiniteScrollView.
class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  // Local UI state for toggling the view mode.
  bool _isGrid = true;
  Timer? _debounce;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Trigger the initial fetch when the screen is first loaded
    context.read<CatalogListBloc>().add(CatalogListFetched());
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  /// Triggered by pulling the list down
  Future<void> _onRefresh() async {
    final bloc = context.read<CatalogListBloc>();
    bloc.add(CatalogListRefreshed());
    // Wait until the state changes out of loading to dismiss the refresh indicator
    await bloc.stream.firstWhere(
      (state) => state.status != CatalogListStatus.loading,
    );
  }

  /// Handles text input with a 500ms debounce to prevent database spam
  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      final currentState = context.read<CatalogListBloc>().state;

      // Preserve existing filters, only update the search query
      final newFilter = CatalogFilter(
        searchQuery: query,
        tags: currentState.filter.tags,
        sourceTypes: currentState.filter.sourceTypes,
        hasPhoto: currentState.filter.hasPhoto,
        minNewPrice: currentState.filter.minNewPrice,
        maxNewPrice: currentState.filter.maxNewPrice,
        minUsedPrice: currentState.filter.minUsedPrice,
        maxUsedPrice: currentState.filter.maxUsedPrice,
        minDefaultPurchasePrice: currentState.filter.minDefaultPurchasePrice,
        maxDefaultPurchasePrice: currentState.filter.maxDefaultPurchasePrice,
        minDefaultSellPrice: currentState.filter.minDefaultSellPrice,
        maxDefaultSellPrice: currentState.filter.maxDefaultSellPrice,
        isArchived: currentState.filter.isArchived,
        minCreatedAt: currentState.filter.minCreatedAt,
        maxCreatedAt: currentState.filter.maxCreatedAt,
        minUpdatedAt: currentState.filter.minUpdatedAt,
        maxUpdatedAt: currentState.filter.maxUpdatedAt,
      );

      context.read<CatalogListBloc>().add(
        CatalogListFilterChanged(filter: newFilter),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildToolbar(),
        Expanded(
          child: BlocBuilder<CatalogListBloc, CatalogListState>(
            builder: (context, state) {
              // Initial Loading State (Full screen spinner)
              if (state.status == CatalogListStatus.initial ||
                  (state.status == CatalogListStatus.loading &&
                      state.items.isEmpty)) {
                return const Center(child: CircularProgressIndicator());
              }

              // Failure State (Empty list with error)
              if (state.status == CatalogListStatus.failure &&
                  state.items.isEmpty) {
                return Center(
                  child: Text(
                    state.errorMessage ?? 'An unexpected error occurred.',
                  ),
                );
              }

              // Success, Pagination and Refresh Loading State
              return RefreshIndicator(
                onRefresh: _onRefresh,
                child: InfiniteScrollView<CatalogItem>(
                  items: state.items,
                  hasReachedMax: state.hasReachedMax,
                  isGrid: _isGrid,
                  emptyWidget: const Center(
                    child: Text('No catalog items found.'),
                  ),
                  onLoadMore: () {
                    context.read<CatalogListBloc>().add(CatalogListFetched());
                  },
                  itemBuilder: (context, item) {
                    // Map the domain entity to the corresponding layout shell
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
  }

  /// Builds the top toolbar with view toggle, persistent search bar, and actions.
  Widget _buildToolbar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        children: [
          // View Toggle
          IconButton(
            icon: Icon(_isGrid ? Icons.view_list : Icons.grid_view),
            onPressed: () {
              setState(() {
                _isGrid = !_isGrid;
              });
            },
          ),
          const SizedBox(width: 8),

          // Persistent Search Bar
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Search...',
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

          // Filter Button
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              final currentState = context.read<CatalogListBloc>().state;
              CatalogFilterBottomSheet.show(
                context,
                currentFilter: currentState.filter,
                currentSort: currentState.sort,
                onFilterChanged: (newFilter, newSort) {
                  // Merge search query as it is maintained outside the bottom sheet
                  final mergedFilter = CatalogFilter(
                    searchQuery: currentState.filter.searchQuery,
                    tags: newFilter.tags,
                    sourceTypes: newFilter.sourceTypes,
                    hasPhoto: newFilter.hasPhoto,
                    minNewPrice: newFilter.minNewPrice,
                    maxNewPrice: newFilter.maxNewPrice,
                    minUsedPrice: newFilter.minUsedPrice,
                    maxUsedPrice: newFilter.maxUsedPrice,
                    minDefaultPurchasePrice: newFilter.minDefaultPurchasePrice,
                    maxDefaultPurchasePrice: newFilter.maxDefaultPurchasePrice,
                    minDefaultSellPrice: newFilter.minDefaultSellPrice,
                    maxDefaultSellPrice: newFilter.maxDefaultSellPrice,
                    isArchived: newFilter.isArchived,
                    minCreatedAt: newFilter.minCreatedAt,
                    maxCreatedAt: newFilter.maxCreatedAt,
                    minUpdatedAt: newFilter.minUpdatedAt,
                    maxUpdatedAt: newFilter.maxUpdatedAt,
                  );

                  context.read<CatalogListBloc>().add(
                    CatalogListFilterChanged(
                      filter: mergedFilter,
                      sort: newSort,
                    ),
                  );
                },
              );
            },
          ),

          // Add / Discover Context Menu
          PopupMenuButton<String>(
            icon: const Icon(Icons.add_circle_outline, size: 28),
            offset: const Offset(0, 40),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            onSelected: (value) {
              if (value == 'discover') {
                // TODO: CHANGE HARDCODE MINIFIG 435
                context.read<AppSyncBloc>().add(
                  const DiscoverItemsRequested(
                    itemType: 'MINIFIG',
                    themeId: '435',
                  ),
                );
              } else if (value == 'custom') {
                context.push('/catalog-form');
              } else if (value == 'sync_all') {
                context.read<CatalogListBloc>().add(
                  CatalogListMassSyncRequested(),
                );
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'discover',
                child: Row(
                  children: [
                    Icon(Icons.cloud_download_outlined, size: 20),
                    SizedBox(width: 12),
                    Text('Discover (Rebrickable)'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'custom',
                child: Row(
                  children: [
                    Icon(Icons.edit_outlined, size: 20),
                    SizedBox(width: 12),
                    Text('Create Custom Item'),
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
          ),
        ],
      ),
    );
  }

  /// Maps a CatalogItem to the generic Grid shell.
  Widget _buildGridCard(CatalogItem item) {
    return BaseGridCard(
      title: item.name,
      imageUrl: item.photoUrl,
      isArchived: item.isArchived,
      subtitleArea: item.tags.isNotEmpty
          ? Wrap(
              spacing: 4,
              children: item.tags.take(2).map((tag) => _buildTag(tag)).toList(),
            )
          : null,
      onTap: () {
        context.push('/catalog-detail/${item.id}');
      },
    );
  }

  /// Maps a CatalogItem to the generic List shell.
  Widget _buildListCard(CatalogItem item) {
    return BaseListCard(
      title: item.name,
      imageUrl: item.photoUrl,
      isArchived: item.isArchived,
      subtitleArea: item.tags.isNotEmpty
          ? Wrap(
              spacing: 4,
              children: item.tags.take(3).map((tag) => _buildTag(tag)).toList(),
            )
          : null,
      trailingArea: item.itemCode != null && item.itemCode!.isNotEmpty
          ? Text(
              item.itemCode!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.bold,
              ),
            )
          : null,
      onTap: () {
        context.push('/catalog-detail/${item.id}');
      },
    );
  }

  /// Helper widget for rendering tags.
  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 10, color: Colors.black87),
      ),
    );
  }
}
