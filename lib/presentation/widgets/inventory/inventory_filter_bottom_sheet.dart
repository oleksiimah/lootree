import 'package:flutter/material.dart';

import '../../../../domain/entities/enums.dart';
import '../../../../domain/repositories/inventory_repository.dart';
import '../catalog/filters/filter_date_range.dart';
import '../catalog/filters/filter_range_slider.dart';
import '../catalog/filters/filter_tri_state_toggle.dart';

/// A reusable bottom sheet for filtering and sorting Inventory Items.
/// Applies changes immediately via [onFilterChanged].
class InventoryFilterBottomSheet extends StatefulWidget {
  final InventoryFilter currentFilter;
  final InventorySort currentSort;
  final Function(InventoryFilter, InventorySort) onFilterChanged;

  const InventoryFilterBottomSheet({
    super.key,
    required this.currentFilter,
    required this.currentSort,
    required this.onFilterChanged,
  });

  /// Helper method to show the bottom sheet globally.
  static void show(
    BuildContext context, {
    required InventoryFilter currentFilter,
    required InventorySort currentSort,
    required Function(InventoryFilter, InventorySort) onFilterChanged,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: InventoryFilterBottomSheet(
          currentFilter: currentFilter,
          currentSort: currentSort,
          onFilterChanged: onFilterChanged,
        ),
      ),
    );
  }

  @override
  State<InventoryFilterBottomSheet> createState() =>
      _InventoryFilterBottomSheetState();
}

class _InventoryFilterBottomSheetState
    extends State<InventoryFilterBottomSheet> {
  late InventoryFilter _filter;
  late InventorySort _sort;

  final TextEditingController _tagController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filter = widget.currentFilter;
    _sort = widget.currentSort;
  }

  @override
  void dispose() {
    _tagController.dispose();
    super.dispose();
  }

  /// Triggers the callback to update the BLoC immediately.
  void _applyChanges() {
    widget.onFilterChanged(_filter, _sort);
  }

  /// Resets all filters to their default clean state.
  void _resetAll() {
    setState(() {
      // Retain context-specific filters (like parentId) but clear user filters
      _filter = InventoryFilter(
        isRootNode: _filter.isRootNode,
        catalogId: _filter.catalogId,
        collectionId: _filter.collectionId,
        parentId: _filter.parentId,
      );
      _sort = const InventorySort(
        field: InventorySortField.createdAt,
        direction: InventorySortDirection.descending,
      );
    });
    _applyChanges();
  }

  // ==========================================
  // ENUM FORMATTERS
  // ==========================================

  String _getSortFieldLabel(InventorySortField field) {
    switch (field) {
      case InventorySortField.name:
        return 'Name';
      case InventorySortField.itemCode:
        return 'Item Code';
      case InventorySortField.createdAt:
        return 'Date Created';
      case InventorySortField.updatedAt:
        return 'Date Updated';
      case InventorySortField.status:
        return 'Status';
      case InventorySortField.quantity:
        return 'Quantity';
      case InventorySortField.actualPurchasePrice:
        return 'Purchase Price';
      case InventorySortField.actualSellPrice:
        return 'Sell Price';
    }
  }

  String _getStatusLabel(LifecycleStatus status) {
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

  @override
  Widget build(BuildContext context) {
    // Stable fixed height: 65% of screen
    final height = MediaQuery.of(context).size.height * 0.65;

    return Container(
      height: height,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              children: [
                _buildSectionTitle('Sorting'),
                _buildSortSection(),
                const Divider(height: 32),

                _buildSectionTitle('Tags'),
                _buildTagInput(),
                const Divider(height: 32),

                _buildSectionTitle('Actual Purchase Price'),
                FilterRangeSlider(
                  minVal: _filter.minActualPurchasePrice,
                  maxVal: _filter.maxActualPurchasePrice,
                  maxLimit: 10000,
                  onChanged: (min, max) {
                    setState(
                      () => _filter = _copyFilterWith(
                        minActualPurchasePrice: min,
                        maxActualPurchasePrice: max,
                      ),
                    );
                    _applyChanges();
                  },
                ),
                const SizedBox(height: 16),

                _buildSectionTitle('Actual Sell Price'),
                FilterRangeSlider(
                  minVal: _filter.minActualSellPrice,
                  maxVal: _filter.maxActualSellPrice,
                  maxLimit: 10000,
                  onChanged: (min, max) {
                    setState(
                      () => _filter = _copyFilterWith(
                        minActualSellPrice: min,
                        maxActualSellPrice: max,
                      ),
                    );
                    _applyChanges();
                  },
                ),
                const Divider(height: 32),

                _buildSectionTitle('Date Created'),
                FilterDateRange(
                  minDate: _filter.minCreatedAt,
                  maxDate: _filter.maxCreatedAt,
                  onDatesChanged: (min, max) {
                    setState(
                      () => _filter = _copyFilterWith(
                        minCreatedAt: min,
                        maxCreatedAt: max,
                      ),
                    );
                    _applyChanges();
                  },
                ),
                const SizedBox(height: 16),

                _buildSectionTitle('Date Updated'),
                FilterDateRange(
                  minDate: _filter.minUpdatedAt,
                  maxDate: _filter.maxUpdatedAt,
                  onDatesChanged: (min, max) {
                    setState(
                      () => _filter = _copyFilterWith(
                        minUpdatedAt: min,
                        maxUpdatedAt: max,
                      ),
                    );
                    _applyChanges();
                  },
                ),
                const Divider(height: 32),

                _buildSectionTitle('Lifecycle Status'),
                _buildStatusMultiSelect(),
                const Divider(height: 32),

                _buildSectionTitle('Completeness'),
                FilterTriStateToggle(
                  value: _filter.isComplete,
                  trueLabel: 'Complete',
                  falseLabel: 'Incomplete',
                  onChanged: (val) {
                    setState(() => _filter = _copyFilterWith(isComplete: val));
                    _applyChanges();
                  },
                ),
                const Divider(height: 32),

                _buildSectionTitle('Photo Status'),
                FilterTriStateToggle(
                  value: _filter.hasPhoto,
                  trueLabel: 'Has Photo',
                  falseLabel: 'No Photo',
                  onChanged: (val) {
                    setState(() => _filter = _copyFilterWith(hasPhoto: val));
                    _applyChanges();
                  },
                ),
                const Divider(height: 32),

                _buildSectionTitle('Catalog Archive Status'),
                FilterTriStateToggle(
                  value: _filter.isCatalogArchived,
                  trueLabel: 'Archived',
                  falseLabel: 'Active',
                  onChanged: (val) {
                    setState(
                      () => _filter = _copyFilterWith(isCatalogArchived: val),
                    );
                    _applyChanges();
                  },
                ),

                const SizedBox(height: 64), // Bottom padding for scrolling
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // WIDGET BUILDERS
  // ==========================================

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton(
            onPressed: _resetAll,
            child: const Text(
              'Reset',
              style: TextStyle(color: Colors.redAccent),
            ),
          ),
          const Text(
            'Filters & Sorting',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.black54,
        ),
      ),
    );
  }

  Widget _buildSortSection() {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: DropdownButtonFormField<InventorySortField>(
            value: _sort.field,
            decoration: const InputDecoration(
              isDense: true,
              border: OutlineInputBorder(),
            ),
            isExpanded: true,
            items: InventorySortField.values.map((field) {
              return DropdownMenuItem(
                value: field,
                child: Text(
                  _getSortFieldLabel(field),
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList(),
            onChanged: (val) {
              if (val != null) {
                setState(
                  () => _sort = InventorySort(
                    field: val,
                    direction: _sort.direction,
                  ),
                );
                _applyChanges();
              }
            },
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 1,
          child: DropdownButtonFormField<InventorySortDirection>(
            value: _sort.direction,
            decoration: const InputDecoration(
              isDense: true,
              border: OutlineInputBorder(),
            ),
            items: InventorySortDirection.values.map((dir) {
              return DropdownMenuItem(
                value: dir,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      dir == InventorySortDirection.ascending
                          ? Icons.arrow_upward
                          : Icons.arrow_downward,
                      size: 18,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      dir == InventorySortDirection.ascending ? 'Asc' : 'Desc',
                    ),
                  ],
                ),
              );
            }).toList(),
            onChanged: (val) {
              if (val != null) {
                setState(
                  () =>
                      _sort = InventorySort(field: _sort.field, direction: val),
                );
                _applyChanges();
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStatusMultiSelect() {
    return Wrap(
      spacing: 8,
      children: LifecycleStatus.values.map((status) {
        final isSelected = _filter.statuses?.contains(status) ?? false;
        return FilterChip(
          label: Text(_getStatusLabel(status)),
          selected: isSelected,
          onSelected: (selected) {
            final currentList = List<LifecycleStatus>.from(
              _filter.statuses ?? [],
            );
            if (selected) {
              currentList.add(status);
            } else {
              currentList.remove(status);
            }

            setState(
              () => _filter = _copyFilterWith(
                statuses: currentList.isEmpty ? null : currentList,
              ),
            );
            _applyChanges();
          },
        );
      }).toList(),
    );
  }

  Widget _buildTagInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _tagController,
                decoration: const InputDecoration(
                  hintText: 'Type tag and press Add',
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (_) => _addTag(),
              ),
            ),
            IconButton(icon: const Icon(Icons.add), onPressed: _addTag),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: (_filter.tags ?? []).map((tag) {
            return InputChip(
              label: Text(tag),
              onDeleted: () {
                final currentList = List<String>.from(_filter.tags ?? [])
                  ..remove(tag);
                setState(
                  () => _filter = _copyFilterWith(
                    tags: currentList.isEmpty ? null : currentList,
                  ),
                );
                _applyChanges();
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  void _addTag() {
    final text = _tagController.text.trim();
    if (text.isNotEmpty) {
      final currentList = List<String>.from(_filter.tags ?? []);
      if (!currentList.contains(text)) {
        currentList.add(text);
        setState(() => _filter = _copyFilterWith(tags: currentList));
        _applyChanges();
      }
      _tagController.clear();
    }
  }

  // ==========================================
  // HELPER: COPY FILTER
  // ==========================================

  InventoryFilter _copyFilterWith({
    String? searchQuery,
    List<String>? tags,
    bool? hasPhoto,
    bool? isCatalogArchived,
    List<LifecycleStatus>? statuses,
    bool? isComplete,
    int? minActualPurchasePrice,
    int? maxActualPurchasePrice,
    int? minActualSellPrice,
    int? maxActualSellPrice,
    DateTime? minCreatedAt,
    DateTime? maxCreatedAt,
    DateTime? minUpdatedAt,
    DateTime? maxUpdatedAt,
  }) {
    return InventoryFilter(
      // Persist contextual filters that shouldn't be overwritten by user
      isRootNode: _filter.isRootNode,
      catalogId: _filter.catalogId,
      collectionId: _filter.collectionId,
      parentId: _filter.parentId,
      // Update mutable user filters
      searchQuery: searchQuery ?? _filter.searchQuery,
      tags: tags ?? _filter.tags,
      hasPhoto: hasPhoto,
      isCatalogArchived: isCatalogArchived,
      statuses: statuses ?? _filter.statuses,
      isComplete: isComplete,
      minActualPurchasePrice:
          minActualPurchasePrice ?? _filter.minActualPurchasePrice,
      maxActualPurchasePrice:
          maxActualPurchasePrice ?? _filter.maxActualPurchasePrice,
      minActualSellPrice: minActualSellPrice ?? _filter.minActualSellPrice,
      maxActualSellPrice: maxActualSellPrice ?? _filter.maxActualSellPrice,
      minCreatedAt: minCreatedAt ?? _filter.minCreatedAt,
      maxCreatedAt: maxCreatedAt ?? _filter.maxCreatedAt,
      minUpdatedAt: minUpdatedAt ?? _filter.minUpdatedAt,
      maxUpdatedAt: maxUpdatedAt ?? _filter.maxUpdatedAt,
    );
  }
}
