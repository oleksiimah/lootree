import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../domain/entities/enums.dart';
import '../../../../domain/entities/inventory_item.dart';
import '../../blocs/inventory/inventory_item_detail/inventory_item_detail_bloc.dart';
import '../../blocs/inventory/inventory_item_detail/inventory_item_detail_event.dart';
import '../../blocs/inventory/inventory_item_detail/inventory_item_detail_state.dart';
import '../../widgets/common/base_list_card.dart';
import '../../widgets/common/item_detail_header_card.dart';

/// Screen for displaying detailed information about a specific Inventory Item.
/// Merges read-only Catalog blueprint data with physical tracking data.
class InventoryItemDetailScreen extends StatefulWidget {
  final int itemId;

  const InventoryItemDetailScreen({super.key, required this.itemId});

  @override
  State<InventoryItemDetailScreen> createState() =>
      _InventoryItemDetailScreenState();
}

class _InventoryItemDetailScreenState extends State<InventoryItemDetailScreen> {
  @override
  void initState() {
    super.initState();
    context.read<InventoryItemDetailBloc>().add(
      InventoryItemDetailFetched(widget.itemId),
    );
  }

  Future<void> _onRefresh() async {
    final bloc = context.read<InventoryItemDetailBloc>();
    bloc.add(InventoryItemDetailRefreshed());
    await bloc.stream.firstWhere(
      (state) => state.status != InventoryItemDetailStatus.loading,
    );
  }

  void _confirmDelete() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirm Deletion'),
        content: const Text(
          'Are you sure you want to delete this inventory item? '
          'If it contains other items, they will be deleted as well.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              context.read<InventoryItemDetailBloc>().add(
                InventoryItemDetailDeleted(),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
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

  @override
  Widget build(BuildContext context) {
    return BlocListener<InventoryItemDetailBloc, InventoryItemDetailState>(
      listenWhen: (previous, current) =>
          previous.popScreen != current.popScreen ||
          previous.errorMessage != current.errorMessage,
      listener: (context, state) {
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage!),
              backgroundColor: Colors.red,
            ),
          );
        }
        if (state.popScreen) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Item successfully deleted.')),
          );
          context.pop();
        }
      },
      child: BlocBuilder<InventoryItemDetailBloc, InventoryItemDetailState>(
        builder: (context, state) {
          final item = state.item;

          return Scaffold(
            appBar: AppBar(
              title: Text(
                item?.catalogName ?? 'Inventory Details',
                style: const TextStyle(fontSize: 18),
              ),
              actions: [if (item != null) _buildPopupMenu(context, item)],
            ),
            body: _buildBody(state),
          );
        },
      ),
    );
  }

  Widget _buildBody(InventoryItemDetailState state) {
    if (state.status == InventoryItemDetailStatus.initial ||
        (state.status == InventoryItemDetailStatus.loading &&
            state.item == null)) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == InventoryItemDetailStatus.failure &&
        state.item == null) {
      return Center(child: Text(state.errorMessage ?? 'An error occurred.'));
    }

    final item = state.item!;

    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header Card mapped from Catalog Data (if available)
            if (state.catalogItem != null)
              ItemDetailHeaderCard(
                title: state.catalogItem!.name,
                itemCode: state.catalogItem!.itemCode,
                imageUrl: state.catalogItem!.photoUrl,
                tags: state.catalogItem!.tags,
                newPrice: state.catalogItem!.newPrice,
                usedPrice: state.catalogItem!.usedPrice,
                isArchived: state.catalogItem!.isArchived,
                bottomActions: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          context.push(
                            '/catalog-detail/${state.catalogItem!.id}',
                          );
                        },
                        icon: const Icon(Icons.menu_book, size: 18),
                        label: const Text('Catalog'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          // TODO: Navigate to collection nested list
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Collection navigation coming soon.',
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.account_tree_outlined, size: 18),
                        label: const Text('Collection'),
                      ),
                    ),
                  ],
                ),
              )
            else
              // Fallback if there is no catalog blueprint linked
              Card(
                margin: const EdgeInsets.all(16.0),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    item.catalogName ?? 'Unknown Custom Item',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

            // Physical Tracking Info Section
            _buildTrackingSection(item),
            const Divider(height: 32),

            // Nested Relationships (Ghost and Real Children)
            _buildConsistsOfSection(state),
            const Divider(height: 32),

            // Parent Container
            _buildPartOfSection(state),

            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildPopupMenu(BuildContext context, InventoryItem item) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert),
      onSelected: (value) {
        switch (value) {
          case 'edit':
            context.push('/inventory-form?inventoryId=${item.id}');
            break;
          case 'delete':
            _confirmDelete();
            break;
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem(
          value: 'edit',
          child: Row(
            children: [
              Icon(Icons.edit_outlined, size: 20),
              SizedBox(width: 12),
              Text('Edit Tracking Info'),
            ],
          ),
        ),
        const PopupMenuItem(
          value: 'delete',
          child: Row(
            children: [
              Icon(Icons.delete_outline, size: 20, color: Colors.red),
              SizedBox(width: 12),
              Text('Delete Physical Item', style: TextStyle(color: Colors.red)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTrackingSection(InventoryItem item) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tracking Details',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _buildInfoRow('Quantity', '${item.quantity} pcs.'),
          const SizedBox(height: 8),
          _buildInfoRow(
            'Purchase Price',
            item.actualPurchasePrice?.toString() ?? '-',
          ),
          const SizedBox(height: 8),
          _buildInfoRow('Sell Price', item.actualSellPrice?.toString() ?? '-'),
          const SizedBox(height: 8),
          _buildInfoRow(
            'Completeness',
            item.isComplete ? 'Complete' : 'Incomplete (Missing)',
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Status', style: TextStyle(color: Colors.grey.shade700)),
              if (item.status != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _getStatusColor(item.status!),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    _getStatusText(item.status!),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              else
                const Text(
                  'None',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
            ],
          ),
          if (item.conditionNotes != null &&
              item.conditionNotes!.isNotEmpty) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Notes & Condition',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(item.conditionNotes!),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: Colors.grey.shade700)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildConsistsOfSection(InventoryItemDetailState state) {
    final previewList = state.consistsOfPreview;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Consists Of (Contents)',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text(
                '(${previewList.length})',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (previewList.isEmpty)
            Text(
              'This item has no expected contents.',
              style: TextStyle(color: Colors.grey.shade500),
            ),
          ...previewList.map((row) {
            if (row.isGhost) {
              final isComplete = state.item!.isComplete;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: BaseListCard(
                  title: row.catalogChild.name,
                  imageUrl: row.catalogChild.photoUrl,
                  subtitleArea: Text(
                    isComplete ? 'Implicitly included' : 'Missing',
                    style: TextStyle(
                      color: isComplete
                          ? Colors.grey.shade500
                          : Colors.red.shade400,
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
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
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
                          color: isComplete
                              ? Colors.grey.shade500
                              : Colors.red.shade400,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  onTap: () {
                    // Navigate to form to instantiate ghost
                    context.push(
                      '/inventory-form?catalogId=${row.catalogChild.id}&parentId=${widget.itemId}',
                    );
                  },
                ),
              );
            } else {
              // ---------------------------------------------------
              // REAL ITEM (Physically instantiated in inventory)
              // ---------------------------------------------------
              final actualItem = row.actualItem!;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: BaseListCard(
                  title: actualItem.catalogName ?? 'Unknown Item',
                  imageUrl:
                      actualItem.catalogRef?.photoUrl ??
                      row.catalogChild.photoUrl,
                  subtitleArea: actualItem.status != null
                      ? Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: _getStatusColor(actualItem.status!),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            _getStatusText(actualItem.status!),
                            style: const TextStyle(
                              fontSize: 10,
                              color: Colors.white,
                            ),
                          ),
                        )
                      : null,
                  trailingArea: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (actualItem.catalogItemCode != null)
                        Text(
                          actualItem.catalogItemCode!,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: Colors.grey.shade600,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      const SizedBox(height: 4),
                      Text(
                        row.requiredQuantity > 0
                            ? '${actualItem.quantity} / ${row.requiredQuantity} pcs.'
                            : '${actualItem.quantity} pcs. (Extra)',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: actualItem.quantity < row.requiredQuantity
                              ? Colors.red
                              : Colors.black,
                        ),
                      ),
                    ],
                  ),
                  onTap: () {
                    // Navigate deeper into the nested item
                    context.push('/inventory-detail/${actualItem.id}');
                  },
                ),
              );
            }
          }),

          // Action to view ALL nested items using the standard InventoryScreen in nested mode
          if (previewList.isNotEmpty) ...[
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () {
                  context.push(
                    Uri(
                      path: '/inventory-composition/${widget.itemId}',
                      queryParameters: {
                        'title': 'Inside: ${state.catalogItem?.name ?? 'Item'}',
                      },
                    ).toString(),
                  );
                },
                icon: const Icon(Icons.open_in_new, size: 16),
                label: const Text('Open Folder View'),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPartOfSection(InventoryItemDetailState state) {
    final previewList = state.partOfPreview;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Part Of (Container)',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          if (previewList.isEmpty)
            Text(
              'This item is not inside any parent container.',
              style: TextStyle(color: Colors.grey.shade500),
            ),
          ...previewList.map((parentItem) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: BaseListCard(
                title: parentItem.catalogName ?? 'Unknown Container',
                imageUrl: parentItem.catalogRef?.photoUrl,
                trailingArea: const Icon(
                  Icons.chevron_right,
                  color: Colors.grey,
                ),
                onTap: () {
                  context.push('/inventory-detail/${parentItem.id}');
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}
