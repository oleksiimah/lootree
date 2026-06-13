import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lootree/presentation/widgets/collection/collection_filter_bottom_sheet.dart';

import '../../../../domain/entities/collection_node.dart';
import '../../../../domain/entities/enums.dart';
import '../../../../domain/repositories/collection_repository.dart';
import '../../blocs/collection/collection_list/collection_list_bloc.dart';
import '../../blocs/collection/collection_list/collection_list_event.dart';
import '../../blocs/collection/collection_list/collection_list_state.dart';
import '../../widgets/common/infinite_scroll_view.dart';
import '../../widgets/common/base_grid_card.dart';
import '../../widgets/common/base_list_card.dart';

/// Main screen for displaying the collection tree.
/// Adapts dynamically for root view, folder-nested view, or catalog-filtered view.
class CollectionScreen extends StatefulWidget {
  final bool isNestedView;
  final String? title;

  // Context indicators to adjust UI permissions
  final int? catalogFilterId;
  final int? parentFolderId;

  const CollectionScreen({
    super.key,
    this.isNestedView = false,
    this.title,
    this.catalogFilterId,
    this.parentFolderId,
  });

  @override
  State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends State<CollectionScreen> {
  bool _isGrid = true;
  Timer? _debounce;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<CollectionListBloc>().add(CollectionListFetched());
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _onRefresh() async {
    final bloc = context.read<CollectionListBloc>();
    bloc.add(CollectionListRefreshed());
    await bloc.stream.firstWhere(
      (state) => state.status != CollectionListStatus.loading,
    );
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      final currentState = context.read<CollectionListBloc>().state;

      // If user types a search query, we override the depth filter
      // to perform a "Deep Search" across the entire branch/tree.
      final isSearching = query.trim().isNotEmpty;

      final newFilter = CollectionFilter(
        searchQuery: query,
        currentRootId: currentState.filter.currentRootId,
        catalogId: currentState.filter.catalogId,
        // Remove depth limits if searching to find nested items
        minRelativeDepth: isSearching ? 1 : 1,
        maxRelativeDepth: isSearching ? null : 1,
      );

      context.read<CollectionListBloc>().add(
        CollectionListFilterChanged(filter: newFilter),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final content = Column(
      children: [
        _buildToolbar(),
        Expanded(
          child: BlocBuilder<CollectionListBloc, CollectionListState>(
            builder: (context, state) {
              if (state.status == CollectionListStatus.initial ||
                  (state.status == CollectionListStatus.loading &&
                      state.nodes.isEmpty)) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state.status == CollectionListStatus.failure &&
                  state.nodes.isEmpty) {
                return Center(
                  child: Text(
                    state.errorMessage ?? 'An unexpected error occurred.',
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: _onRefresh,
                child: InfiniteScrollView<CollectionNode>(
                  items: state.nodes,
                  hasReachedMax: state.hasReachedMax,
                  isGrid: _isGrid,
                  emptyWidget: Center(
                    child: Text(
                      widget.catalogFilterId != null
                          ? 'This item is not in any collection.'
                          : 'This folder is empty.',
                    ),
                  ),
                  onLoadMore: () {
                    context.read<CollectionListBloc>().add(
                      CollectionListFetched(),
                    );
                  },
                  itemBuilder: (context, node) {
                    if (_isGrid) {
                      return _buildGridCard(node, state.isDeepSearch);
                    } else {
                      return _buildListCard(node, state.isDeepSearch);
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
            widget.title ?? 'Collection',
            style: const TextStyle(fontSize: 18),
          ),
        ),
        body: SafeArea(child: content),
      );
    }

    return content;
  }

  Widget _buildToolbar() {
    // Business Rule: Cannot add a collection node directly from a Catalog filtered view.
    final bool canAddNode = widget.catalogFilterId == null;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        children: [
          IconButton(
            icon: Icon(_isGrid ? Icons.view_list : Icons.grid_view),
            onPressed: () => setState(() => _isGrid = !_isGrid),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Search collection...',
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
              final currentState = context.read<CollectionListBloc>().state;
              CollectionFilterBottomSheet.show(
                context,
                currentFilter: currentState.filter,
                currentSort: currentState.sort,
                onFilterChanged: (newFilter, newSort) {
                  final mergedFilter = CollectionFilter(
                    searchQuery: currentState.filter.searchQuery,
                    logicalTypes: newFilter.logicalTypes,
                    minProgress: newFilter.minProgress,
                    maxProgress: newFilter.maxProgress,
                    minCachedNewPrice: newFilter.minCachedNewPrice,
                    maxCachedNewPrice: newFilter.maxCachedNewPrice,
                    minCachedUsedPrice: newFilter.minCachedUsedPrice,
                    maxCachedUsedPrice: newFilter.maxCachedUsedPrice,
                    minCreatedAt: newFilter.minCreatedAt,
                    maxCreatedAt: newFilter.maxCreatedAt,
                    minUpdatedAt: newFilter.minUpdatedAt,
                    maxUpdatedAt: newFilter.maxUpdatedAt,
                    currentRootId: currentState.filter.currentRootId,
                    catalogId: currentState.filter.catalogId,
                    minRelativeDepth: currentState.filter.minRelativeDepth,
                    maxRelativeDepth: currentState.filter.maxRelativeDepth,
                  );

                  context.read<CollectionListBloc>().add(
                    CollectionListFilterChanged(
                      filter: mergedFilter,
                      sort: newSort,
                    ),
                  );
                },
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

  Widget _buildGridCard(CollectionNode node, bool isDeepSearch) {
    final bool isFolder = node.logicalType != LogicalType.leaf;

    return BaseGridCard(
      title: node.name,
      imageUrl: node.displayPhotoUrl,
      // If doing a deep search, show the breadcrumb path as subtitle
      subtitleArea: isDeepSearch && node.fullPath.isNotEmpty
          ? Text(
              _formatPath(node.fullPath),
              style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            )
          : null,
      topLeftOverlay: isFolder ? _buildFolderBadge() : null,
      bottomImageOverlay: _buildProgressOverlay(node),
      onTap: () => _handleNodeTap(node),
    );
  }

  Widget _buildListCard(CollectionNode node, bool isDeepSearch) {
    final bool isFolder = node.logicalType != LogicalType.leaf;

    return BaseListCard(
      title: node.name,
      imageUrl: node.displayPhotoUrl,
      topLeftOverlay: isFolder ? _buildFolderBadge() : null,
      subtitleArea: isDeepSearch && node.fullPath.isNotEmpty
          ? Text(
              _formatPath(node.fullPath),
              style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            )
          : null,
      trailingArea: _buildProgressCircular(node),
      onTap: () => _handleNodeTap(node),
    );
  }

  // ==========================================
  // HELPERS & SUB-WIDGETS
  // ==========================================

  void _handleNodeTap(CollectionNode node) {
    if (node.logicalType == LogicalType.leaf) {
      // It's a leaf -> View node details or linked catalog item
      // For now, let's open a placeholder route for node details
      context.push('/collection-node/${node.id}');
    } else {
      // It's a folder (AND/OR) -> Open nested collection screen
      context.push(
        Uri(
          path: '/collection-nested',
          queryParameters: {'parentId': node.id.toString(), 'title': node.name},
        ).toString(),
      );
    }
  }

  /// Converts technical `/1/4/` into readable `Root > Season 1`
  /// (Placeholder formatting until full path names are cached, or just showing raw ID path for now)
  String _formatPath(String rawPath) {
    final clean = rawPath.replaceAll('/', ' > ').trim();
    if (clean.startsWith('>')) return clean.substring(1).trim();
    return clean;
  }

  Widget _buildFolderBadge() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.85),
        borderRadius: BorderRadius.circular(4),
      ),
      child: const Icon(Icons.folder_open, size: 16, color: Colors.white),
    );
  }

  /// Progress overlay for Grid View (Text + Bar at the bottom)
  Widget _buildProgressOverlay(CollectionNode node) {
    final double percent = node.targetCollectionQty > 0
        ? (node.cachedProgress / node.targetCollectionQty).clamp(0.0, 1.0)
        : 0.0;

    final bool isComplete = node.isCompleted;

    return Container(
      color: Colors.black.withOpacity(0.6),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${node.cachedProgress} / ${node.targetCollectionQty}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${(percent * 100).toInt()}%',
                style: TextStyle(
                  color: isComplete ? Colors.greenAccent : Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: percent,
            backgroundColor: Colors.white30,
            color: isComplete ? Colors.greenAccent : Colors.blueAccent,
            minHeight: 3,
          ),
        ],
      ),
    );
  }

  /// Circular Progress for List View
  Widget _buildProgressCircular(CollectionNode node) {
    final double percent = node.targetCollectionQty > 0
        ? (node.cachedProgress / node.targetCollectionQty).clamp(0.0, 1.0)
        : 0.0;

    final bool isComplete = node.isCompleted;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '${node.cachedProgress} / ${node.targetCollectionQty} шт.',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: Colors.grey.shade700,
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: 32,
          height: 32,
          child: Stack(
            fit: StackFit.expand,
            children: [
              CircularProgressIndicator(
                value: percent,
                strokeWidth: 3,
                backgroundColor: Colors.grey.shade200,
                color: isComplete ? Colors.green : Colors.blue,
              ),
              Center(
                child: Text(
                  '${(percent * 100).toInt()}%',
                  style: const TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
