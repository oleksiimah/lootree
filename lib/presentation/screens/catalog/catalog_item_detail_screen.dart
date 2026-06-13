import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../domain/entities/catalog_composition.dart';
import '../../../../domain/entities/catalog_item.dart';
import '../../../../domain/usecases/catalog/delete_catalog_items_usecase.dart';
import '../../blocs/app_sync/app_sync_bloc.dart';
import '../../blocs/app_sync/app_sync_event.dart';
import '../../blocs/app_sync/app_sync_state.dart';
import '../../blocs/catalog/catalog_item_detail/catalog_item_detail_bloc.dart';
import '../../blocs/catalog/catalog_item_detail/catalog_item_detail_event.dart';
import '../../blocs/catalog/catalog_item_detail/catalog_item_detail_state.dart';
import '../../widgets/common/base_list_card.dart';
import '../../widgets/common/item_detail_header_card.dart';

/// Screen for displaying detailed information about a specific Catalog Item.
class CatalogItemDetailScreen extends StatefulWidget {
  final int itemId;

  const CatalogItemDetailScreen({super.key, required this.itemId});

  @override
  State<CatalogItemDetailScreen> createState() =>
      _CatalogItemDetailScreenState();
}

class _CatalogItemDetailScreenState extends State<CatalogItemDetailScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CatalogItemDetailBloc>().add(
      CatalogItemDetailFetched(widget.itemId),
    );
  }

  Future<void> _onRefresh() async {
    final bloc = context.read<CatalogItemDetailBloc>();
    bloc.add(CatalogItemDetailRefreshed());
    await bloc.stream.firstWhere(
      (state) => state.status != CatalogItemDetailStatus.loading,
    );
  }

  void _confirmDelete() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirm Deletion'),
        content: const Text(
          'Are you sure you want to delete this item? If it is used in collections or inventory, it will be safely archived instead.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              context.read<CatalogItemDetailBloc>().add(
                CatalogItemDetailDeleted(),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CatalogItemDetailBloc, CatalogItemDetailState>(
      listenWhen: (previous, current) =>
          previous.popScreen != current.popScreen,
      listener: (context, state) {
        if (state.popScreen) {
          if (state.deleteResult == CatalogDeleteResult.archived) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Item was safely archived because it is currently in use.',
                ),
              ),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Item successfully deleted.')),
            );
          }
          context.pop();
        }
      },
      child: BlocBuilder<CatalogItemDetailBloc, CatalogItemDetailState>(
        builder: (context, state) {
          final item = state.item;

          return Scaffold(
            appBar: AppBar(
              title: Text(
                item?.name ?? 'Details',
                style: const TextStyle(fontSize: 18),
              ),
              actions: [
                // Global Sync Spinner inside the AppBar
                BlocBuilder<AppSyncBloc, AppSyncState>(
                  builder: (context, syncState) {
                    if (syncState.status == AppSyncStatus.inProgress) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0),
                        child: SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
                if (item != null) _buildPopupMenu(context, item),
              ],
            ),
            body: _buildBody(state),
          );
        },
      ),
    );
  }

  Widget _buildBody(CatalogItemDetailState state) {
    if (state.status == CatalogItemDetailStatus.initial ||
        (state.status == CatalogItemDetailStatus.loading &&
            state.item == null)) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == CatalogItemDetailStatus.failure && state.item == null) {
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
            ItemDetailHeaderCard(
              title: item.name,
              itemCode: item.itemCode,
              imageUrl: item.photoUrl,
              tags: item.tags,
              newPrice: item.newPrice,
              usedPrice: item.usedPrice,
              isArchived: item.isArchived,
              bottomActions: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        // Navigate to the nested inventory list filtered by this catalog item
                        context.push(
                          Uri(
                            path: '/inventory-nested',
                            queryParameters: {
                              'catalogId': item.id.toString(),
                              'title': '${item.name} (Inventory)',
                            },
                          ).toString(),
                        );
                      },
                      icon: const Icon(Icons.inventory_2_outlined, size: 18),
                      label: const Text('Inventory'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        // TODO: Navigate to collection nested list
                      },
                      icon: const Icon(Icons.account_tree_outlined, size: 18),
                      label: const Text('Collection'),
                    ),
                  ),
                ],
              ),
            ),

            _buildFinanceSection(item),
            const Divider(height: 32),

            _buildCompositionPreview(
              title: 'Consists Of',
              previewList: state.consistsOfPreview,
              totalCount: item.totalChildrenCount,
              asParent: true,
            ),
            const Divider(height: 32),

            _buildCompositionPreview(
              title: 'Part Of',
              previewList: state.partOfPreview,
              totalCount: item.totalParentCount,
              asParent: false,
            ),

            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildPopupMenu(BuildContext context, CatalogItem item) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert),
      onSelected: (value) {
        switch (value) {
          case 'sync':
            if (item.apiQuery != null) {
              context.read<AppSyncBloc>().add(
                SyncItemRequested(item.apiQuery!),
              );
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Syncing with API in background...'),
                ),
              );
            }
            break;
          case 'edit':
            context.push('/catalog-form', extra: item);
            break;
          case 'delete':
            _confirmDelete();
            break;
        }
      },
      itemBuilder: (context) => [
        if (item.apiQuery != null && item.apiQuery!.isNotEmpty)
          const PopupMenuItem(
            value: 'sync',
            child: Row(
              children: [
                Icon(Icons.sync, size: 20),
                SizedBox(width: 12),
                Text('Sync with API'),
              ],
            ),
          ),
        const PopupMenuItem(
          value: 'edit',
          child: Row(
            children: [
              Icon(Icons.edit_outlined, size: 20),
              SizedBox(width: 12),
              Text('Edit'),
            ],
          ),
        ),
        const PopupMenuItem(
          value: 'delete',
          child: Row(
            children: [
              Icon(Icons.delete_outline, size: 20, color: Colors.red),
              SizedBox(width: 12),
              Text('Delete', style: TextStyle(color: Colors.red)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFinanceSection(CatalogItem item) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Finance',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _buildInfoRow(
            'Default Purchase Price',
            item.defaultPurchasePrice?.toString() ?? '0',
          ),
          const SizedBox(height: 8),
          _buildInfoRow(
            'Default Sell Price',
            item.defaultSellPrice?.toString() ?? '0',
          ),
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

  Widget _buildCompositionPreview({
    required String title,
    required List<CatalogComposition> previewList,
    required int totalCount,
    required bool asParent,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '($totalCount)',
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
              'No items found.',
              style: TextStyle(color: Colors.grey.shade500),
            ),

          ...previewList.map((comp) {
            final targetItem = asParent ? comp.child : comp.parent;
            if (targetItem == null) return const SizedBox.shrink();

            return Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: BaseListCard(
                title: targetItem.name,
                imageUrl: targetItem.photoUrl,
                trailingArea: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (targetItem.itemCode != null &&
                        targetItem.itemCode!.isNotEmpty)
                      Text(
                        targetItem.itemCode!,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    const SizedBox(height: 4),
                    Text(
                      '${comp.quantity} pcs.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                onTap: () {
                  // Enable deep nesting navigation (detail inside detail)
                  context.push('/catalog-detail/${targetItem.id}');
                },
              ),
            );
          }),

          if (totalCount > previewList.length) ...[
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () {
                  context.push(
                    Uri(
                      path: '/catalog-composition/${widget.itemId}',
                      queryParameters: {
                        'asParent': asParent.toString(),
                        'title': title,
                      },
                    ).toString(),
                  );
                },
                icon: const Icon(Icons.open_in_new, size: 16),
                label: Text('Show all ($totalCount)'),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
