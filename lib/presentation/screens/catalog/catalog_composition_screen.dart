import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lootree/presentation/widgets/catalog/catalog_filter_bottom_sheet.dart';

import '../../../../domain/entities/catalog_composition.dart';
import '../../../../domain/entities/catalog_item.dart';
import '../../../../domain/repositories/catalog_repository.dart';
import '../../blocs/catalog/catalog_composition_list/catalog_composition_list_bloc.dart';
import '../../blocs/catalog/catalog_composition_list/catalog_composition_list_event.dart';
import '../../blocs/catalog/catalog_composition_list/catalog_composition_list_state.dart';
import '../../widgets/common/infinite_scroll_view.dart';
import '../../widgets/common/base_grid_card.dart';
import '../../widgets/common/base_list_card.dart';

/// Screen for displaying Catalog Compositions (Consists Of / Part Of).
/// Reuses the layout style of the main Catalog Screen but focuses on relationships.
class CatalogCompositionScreen extends StatefulWidget {
  final String title;

  const CatalogCompositionScreen({super.key, required this.title});

  @override
  State<CatalogCompositionScreen> createState() =>
      _CatalogCompositionScreenState();
}

class _CatalogCompositionScreenState extends State<CatalogCompositionScreen> {
  bool _isGrid = true;
  Timer? _debounce;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<CatalogCompositionListBloc>().add(
      CatalogCompositionListFetched(),
    );
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  /// Triggered by pulling the list down
  Future<void> _onRefresh() async {
    final bloc = context.read<CatalogCompositionListBloc>();
    bloc.add(CatalogCompositionListRefreshed());
    await bloc.stream.firstWhere(
      (state) => state.status != CatalogCompositionListStatus.loading,
    );
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      final currentState = context.read<CatalogCompositionListBloc>().state;

      final newFilter = CatalogFilter(
        searchQuery: query,
        tags: currentState.filter.tags,
        sourceTypes: currentState.filter.sourceTypes,
        hasPhoto: currentState.filter.hasPhoto,
      );

      context.read<CatalogCompositionListBloc>().add(
        CatalogCompositionListFilterChanged(filter: newFilter),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title, style: const TextStyle(fontSize: 18)),
        // The back button is added automatically by Flutter's AppBar
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildToolbar(),
            const Divider(height: 1),
            Expanded(
              child:
                  BlocBuilder<
                    CatalogCompositionListBloc,
                    CatalogCompositionListState
                  >(
                    builder: (context, state) {
                      if (state.status ==
                              CatalogCompositionListStatus.initial ||
                          (state.status ==
                                  CatalogCompositionListStatus.loading &&
                              state.compositions.isEmpty)) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (state.status ==
                              CatalogCompositionListStatus.failure &&
                          state.compositions.isEmpty) {
                        return Center(
                          child: Text(
                            state.errorMessage ??
                                'An unexpected error occurred.',
                          ),
                        );
                      }

                      return RefreshIndicator(
                        onRefresh: _onRefresh,
                        child: InfiniteScrollView<CatalogComposition>(
                          items: state.compositions,
                          hasReachedMax: state.hasReachedMax,
                          isGrid: _isGrid,
                          emptyWidget: const Center(
                            child: Text('Немає пов\'язаних об\'єктів.'),
                          ),
                          onLoadMore: () {
                            context.read<CatalogCompositionListBloc>().add(
                              CatalogCompositionListFetched(),
                            );
                          },
                          itemBuilder: (context, composition) {
                            if (_isGrid) {
                              return _buildGridCard(composition);
                            } else {
                              return _buildListCard(composition);
                            }
                          },
                        ),
                      );
                    },
                  ),
            ),
          ],
        ),
      ),
    );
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
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              final currentState = context
                  .read<CatalogCompositionListBloc>()
                  .state;
              CatalogFilterBottomSheet.show(
                context,
                currentFilter: currentState.filter,
                currentSort: currentState.sort,
                onFilterChanged: (newFilter, newSort) {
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

                  context.read<CatalogCompositionListBloc>().add(
                    CatalogCompositionListFilterChanged(
                      filter: mergedFilter,
                      sort: newSort,
                    ),
                  );
                },
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.add_circle_outline, size: 28),
            onPressed: () {
              // TODO: Navigate to selection screen to link a new parent/child
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Тут буде екран додавання зв\'язку'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  CatalogItem? _getTargetItem(CatalogComposition composition) {
    // If we are viewing "asParent", the target to display is the child, and vice versa.
    final isAsParent = context.read<CatalogCompositionListBloc>().asParent;
    return isAsParent ? composition.child : composition.parent;
  }

  Widget _buildGridCard(CatalogComposition composition) {
    final targetItem = _getTargetItem(composition);
    if (targetItem == null) return const SizedBox.shrink();

    return BaseGridCard(
      title: targetItem.name,
      imageUrl: targetItem.photoUrl,
      isArchived: targetItem.isArchived,
      subtitleArea: targetItem.tags.isNotEmpty
          ? Wrap(
              spacing: 4,
              children: targetItem.tags
                  .take(2)
                  .map((tag) => _buildTag(tag))
                  .toList(),
            )
          : null,
      topLeftOverlay: _buildQuantityBadge(composition.quantity),
      onTap: () {
        context.push('/catalog-detail/${targetItem.id}');
      },
    );
  }

  Widget _buildListCard(CatalogComposition composition) {
    final targetItem = _getTargetItem(composition);
    if (targetItem == null) return const SizedBox.shrink();

    return BaseListCard(
      title: targetItem.name,
      imageUrl: targetItem.photoUrl,
      isArchived: targetItem.isArchived,
      subtitleArea: targetItem.tags.isNotEmpty
          ? Wrap(
              spacing: 4,
              children: targetItem.tags
                  .take(3)
                  .map((tag) => _buildTag(tag))
                  .toList(),
            )
          : null,
      trailingArea: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (targetItem.itemCode != null && targetItem.itemCode!.isNotEmpty)
            Text(
              targetItem.itemCode!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.bold,
              ),
            ),
          const SizedBox(height: 4),
          Text(
            '${composition.quantity} шт.',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
        ],
      ),
      onTap: () {
        context.push('/catalog-detail/${targetItem.id}');
      },
    );
  }

  Widget _buildQuantityBadge(int quantity) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.65),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        'x$quantity',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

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
