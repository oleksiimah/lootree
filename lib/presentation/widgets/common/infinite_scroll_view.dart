import 'package:flutter/material.dart';

/// A generic, smart widget that handles infinite scrolling, pagination,
/// and switching between Grid and List views.
/// It uses generics `<T>` so it can work with CatalogItem, CatalogComposition, or anything else.
class InfiniteScrollView<T> extends StatefulWidget {
  final List<T> items;
  final bool hasReachedMax;
  final VoidCallback onLoadMore;
  final Widget Function(BuildContext context, T item) itemBuilder;

  /// Determines whether to display items as a Grid or a List.
  final bool isGrid;

  /// Displayed when the items list is completely empty.
  final Widget? emptyWidget;

  const InfiniteScrollView({
    super.key,
    required this.items,
    required this.hasReachedMax,
    required this.onLoadMore,
    required this.itemBuilder,
    this.isGrid = true,
    this.emptyWidget,
  });

  @override
  State<InfiniteScrollView<T>> createState() => _InfiniteScrollViewState<T>();
}

class _InfiniteScrollViewState<T> extends State<InfiniteScrollView<T>> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      widget.onLoadMore();
    }
  }

  /// Checks if the user has scrolled to the bottom 90% of the list.
  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) {
      return widget.emptyWidget ??
          const Center(child: Text('Немає даних для відображення'));
    }

    return CustomScrollView(
      controller: _scrollController,
      // Always physics that allow scrolling even if items don't fill the screen
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        if (widget.isGrid) _buildGrid() else _buildList(),

        // The bottom loading indicator
        if (!widget.hasReachedMax)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 24.0),
              child: Center(child: CircularProgressIndicator()),
            ),
          ),
      ],
    );
  }

  Widget _buildGrid() {
    return SliverPadding(
      padding: const EdgeInsets.all(8.0),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.70,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) => widget.itemBuilder(context, widget.items[index]),
          childCount: widget.items.length,
        ),
      ),
    );
  }

  Widget _buildList() {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) => widget.itemBuilder(context, widget.items[index]),
          childCount: widget.items.length,
        ),
      ),
    );
  }
}
