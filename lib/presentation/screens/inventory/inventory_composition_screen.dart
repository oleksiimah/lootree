import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../domain/entities/enums.dart';
import '../../../../domain/entities/inventory_item.dart';
import '../../blocs/inventory/inventory_composition_list/inventory_composition_list_bloc.dart';
import '../../blocs/inventory/inventory_composition_list/inventory_composition_list_event.dart';
import '../../blocs/inventory/inventory_composition_list/inventory_composition_list_state.dart';
import '../../widgets/common/infinite_scroll_view.dart';
import '../../widgets/common/base_grid_card.dart';
import '../../widgets/common/base_list_card.dart';

/// Screen for displaying nested inventory compositions (Consists Of).
class InventoryCompositionScreen extends StatefulWidget {
  final int parentId;
  final String title;

  const InventoryCompositionScreen({
    super.key,
    required this.parentId,
    required this.title,
  });

  @override
  State<InventoryCompositionScreen> createState() =>
      _InventoryCompositionScreenState();
}

class _InventoryCompositionScreenState
    extends State<InventoryCompositionScreen> {
  bool _isGrid = true;
  Timer? _debounce;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<InventoryCompositionListBloc>().add(
      InventoryCompositionListFetched(widget.parentId),
    );
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _onRefresh() async {
    final bloc = context.read<InventoryCompositionListBloc>();
    bloc.add(InventoryCompositionListRefreshed());
    await bloc.stream.firstWhere(
      (state) => state.status != InventoryCompositionListStatus.loading,
    );
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      // Future: Implement local filtering in BLoC if needed
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title, style: const TextStyle(fontSize: 18)),
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildToolbar(),
            const Divider(height: 1),
            Expanded(
              child:
                  BlocBuilder<
                    InventoryCompositionListBloc,
                    InventoryCompositionListState
                  >(
                    builder: (context, state) {
                      if (state.status ==
                              InventoryCompositionListStatus.initial ||
                          (state.status ==
                                  InventoryCompositionListStatus.loading &&
                              state.compositions.isEmpty)) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (state.status ==
                              InventoryCompositionListStatus.failure &&
                          state.compositions.isEmpty) {
                        return Center(
                          child: Text(state.errorMessage ?? 'Error'),
                        );
                      }

                      return RefreshIndicator(
                        onRefresh: _onRefresh,
                        child: InfiniteScrollView<InventoryCompositionRow>(
                          items: state.compositions,
                          hasReachedMax: true,
                          isGrid: _isGrid,
                          emptyWidget: const Center(
                            child: Text('This container is empty.'),
                          ),
                          onLoadMore: () {},
                          itemBuilder: (context, row) {
                            if (_isGrid) {
                              return _buildGridCard(row);
                            } else {
                              return _buildListCard(row);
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
            onPressed: () => setState(() => _isGrid = !_isGrid),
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
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Filters coming soon.')),
              );
            },
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, size: 28),
            offset: const Offset(0, 40),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            onSelected: (value) {
              if (value == 'sync_all') {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('Syncing...')));
              }
            },
            itemBuilder: (context) => [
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

  // ==========================================
  // CARD BUILDERS
  // ==========================================

  Widget _buildGridCard(InventoryCompositionRow row) {
    if (row.isGhost) {
      final isComplete =
          context
              .read<InventoryCompositionListBloc>()
              .state
              .parentItem
              ?.isComplete ??
          true;

      return BaseGridCard(
        title: row.catalogChild.name,
        imageUrl: row.catalogChild.photoUrl,
        topLeftOverlay: _buildGridTopLeftOverlay(
          quantityText: isComplete
              ? '${row.requiredQuantity} / ${row.requiredQuantity}'
              : '0 / ${row.requiredQuantity}',
        ),
        subtitleArea: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            isComplete ? 'Implicitly included' : 'Missing',
            style: TextStyle(
              color: isComplete ? Colors.grey.shade500 : Colors.red.shade400,
              fontSize: 12,
            ),
          ),
        ),
        onTap: () {
          // Open Create Form for ghost item
          context.push(
            '/inventory-form?catalogId=${row.catalogChild.id}&parentId=${widget.parentId}',
          );
        },
      );
    }

    final actualItem = row.actualItem!;
    final qtyText = row.requiredQuantity > 0
        ? '${actualItem.quantity} / ${row.requiredQuantity}'
        : '${actualItem.quantity}';

    return BaseGridCard(
      title: actualItem.catalogName ?? 'Unknown',
      imageUrl: actualItem.catalogRef?.photoUrl ?? row.catalogChild.photoUrl,
      topLeftOverlay: _buildGridTopLeftOverlay(
        quantityText: qtyText,
        isComplete: actualItem.isComplete,
        hasNotes:
            actualItem.conditionNotes != null &&
            actualItem.conditionNotes!.isNotEmpty,
      ),
      subtitleArea: _buildStatusArea(actualItem),
      onTap: () {
        context.push('/inventory-detail/${actualItem.id}');
      },
    );
  }

  Widget _buildListCard(InventoryCompositionRow row) {
    if (row.isGhost) {
      final isComplete =
          context
              .read<InventoryCompositionListBloc>()
              .state
              .parentItem
              ?.isComplete ??
          true;

      return BaseListCard(
        title: row.catalogChild.name,
        imageUrl: row.catalogChild.photoUrl,
        subtitleArea: Text(
          isComplete ? 'Implicitly included' : 'Missing',
          style: TextStyle(
            color: isComplete ? Colors.grey.shade500 : Colors.red.shade400,
            fontSize: 12,
          ),
        ),
        trailingArea: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (row.catalogChild.itemCode != null)
              Text(
                row.catalogChild.itemCode!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey.shade500,
                  fontWeight: FontWeight.bold,
                ),
              ),
            const SizedBox(height: 4),
            Text(
              isComplete
                  ? '${row.requiredQuantity} / ${row.requiredQuantity} pcs.'
                  : '0 / ${row.requiredQuantity} pcs.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isComplete ? Colors.grey.shade500 : Colors.red.shade400,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        onTap: () {
          // Open Create Form for ghost item
          context.push(
            '/inventory-form?catalogId=${row.catalogChild.id}&parentId=${widget.parentId}',
          );
        },
      );
    }

    final actualItem = row.actualItem!;
    return BaseListCard(
      title: actualItem.catalogName ?? 'Unknown Item',
      imageUrl: actualItem.catalogRef?.photoUrl ?? row.catalogChild.photoUrl,
      subtitleArea: _buildStatusArea(actualItem),
      trailingArea: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (actualItem.catalogItemCode != null)
            Text(
              actualItem.catalogItemCode!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.bold,
              ),
            ),
          const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (actualItem.conditionNotes != null &&
                  actualItem.conditionNotes!.isNotEmpty) ...[
                const Icon(
                  Icons.sticky_note_2,
                  size: 16,
                  color: Colors.black87,
                ),
                const SizedBox(width: 4),
              ],
              if (!actualItem.isComplete) ...[
                const Icon(
                  Icons.extension_off,
                  size: 16,
                  color: Colors.black87,
                ),
                const SizedBox(width: 4),
              ],
              Text(
                row.requiredQuantity > 0
                    ? '${actualItem.quantity} / ${row.requiredQuantity} pcs.'
                    : '${actualItem.quantity} pcs.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: actualItem.quantity < row.requiredQuantity
                      ? Colors.red
                      : Colors.black87,
                ),
              ),
            ],
          ),
        ],
      ),
      onTap: () {
        context.push('/inventory-detail/${actualItem.id}');
      },
    );
  }

  Widget _buildGridTopLeftOverlay({
    required String quantityText,
    bool isComplete = true,
    bool hasNotes = false,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.65),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            quantityText,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        if (!isComplete) ...[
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
        if (hasNotes) ...[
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
