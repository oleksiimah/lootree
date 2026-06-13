import 'package:flutter/material.dart';

import '../../../../domain/entities/enums.dart';
import '../../../../domain/repositories/collection_repository.dart';
import '../catalog/filters/filter_date_range.dart';
import '../catalog/filters/filter_range_slider.dart';

/// A reusable bottom sheet for filtering and sorting Collection Nodes.
/// Applies changes immediately via [onFilterChanged].
class CollectionFilterBottomSheet extends StatefulWidget {
  final CollectionFilter currentFilter;
  final CollectionSort currentSort;
  final Function(CollectionFilter, CollectionSort) onFilterChanged;

  const CollectionFilterBottomSheet({
    super.key,
    required this.currentFilter,
    required this.currentSort,
    required this.onFilterChanged,
  });

  /// Helper method to show the bottom sheet globally.
  static void show(
    BuildContext context, {
    required CollectionFilter currentFilter,
    required CollectionSort currentSort,
    required Function(CollectionFilter, CollectionSort) onFilterChanged,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: CollectionFilterBottomSheet(
          currentFilter: currentFilter,
          currentSort: currentSort,
          onFilterChanged: onFilterChanged,
        ),
      ),
    );
  }

  @override
  State<CollectionFilterBottomSheet> createState() =>
      _CollectionFilterBottomSheetState();
}

class _CollectionFilterBottomSheetState
    extends State<CollectionFilterBottomSheet> {
  late CollectionFilter _filter;
  late CollectionSort _sort;

  @override
  void initState() {
    super.initState();
    _filter = widget.currentFilter;
    _sort = widget.currentSort;
  }

  /// Triggers the callback to update the BLoC immediately.
  void _applyChanges() {
    widget.onFilterChanged(_filter, _sort);
  }

  /// Resets all user-facing filters to their default clean state.
  void _resetAll() {
    setState(() {
      // Retain context-specific implicit filters (like currentRootId)
      _filter = CollectionFilter(
        currentRootId: _filter.currentRootId,
        catalogId: _filter.catalogId,
        minRelativeDepth: _filter.minRelativeDepth,
        maxRelativeDepth: _filter.maxRelativeDepth,
        searchQuery: _filter.searchQuery, // Preserve search query if active
      );
      _sort = const CollectionSort(
        field: CollectionSortField.createdAt,
        direction: CollectionSortDirection.descending,
      );
    });
    _applyChanges();
  }

  // ==========================================
  // ENUM FORMATTERS
  // ==========================================

  String _getSortFieldLabel(CollectionSortField field) {
    switch (field) {
      case CollectionSortField.name:
        return 'Name';
      case CollectionSortField.createdAt:
        return 'Date Created';
      case CollectionSortField.updatedAt:
        return 'Date Updated';
      case CollectionSortField.progress:
        return 'Progress (Collected)';
      case CollectionSortField.targetQty:
        return 'Target Quantity';
      case CollectionSortField.cachedNewPrice:
        return 'Value (New)';
      case CollectionSortField.cachedUsedPrice:
        return 'Value (Used)';
    }
  }

  String _getLogicalTypeLabel(LogicalType type) {
    switch (type) {
      case LogicalType.and:
        return 'Folder (AND)';
      case LogicalType.or:
        return 'Folder (OR)';
      case LogicalType.leaf:
        return 'Item (Leaf)';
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

                _buildSectionTitle('Node Type'),
                _buildLogicalTypeMultiSelect(),
                const Divider(height: 32),

                _buildSectionTitle('Progress Range (Collected items)'),
                FilterRangeSlider(
                  minVal: _filter.minProgress,
                  maxVal: _filter.maxProgress,
                  maxLimit: 1000,
                  onChanged: (min, max) {
                    setState(
                      () => _filter = _copyFilterWith(
                        minProgress: min,
                        maxProgress: max,
                      ),
                    );
                    _applyChanges();
                  },
                ),
                const Divider(height: 32),

                _buildSectionTitle('Total Value (New)'),
                FilterRangeSlider(
                  minVal: _filter.minCachedNewPrice,
                  maxVal: _filter.maxCachedNewPrice,
                  maxLimit: 10000,
                  onChanged: (min, max) {
                    setState(
                      () => _filter = _copyFilterWith(
                        minCachedNewPrice: min,
                        maxCachedNewPrice: max,
                      ),
                    );
                    _applyChanges();
                  },
                ),
                const SizedBox(height: 16),

                _buildSectionTitle('Total Value (Used)'),
                FilterRangeSlider(
                  minVal: _filter.minCachedUsedPrice,
                  maxVal: _filter.maxCachedUsedPrice,
                  maxLimit: 10000,
                  onChanged: (min, max) {
                    setState(
                      () => _filter = _copyFilterWith(
                        minCachedUsedPrice: min,
                        maxCachedUsedPrice: max,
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
          child: DropdownButtonFormField<CollectionSortField>(
            value: _sort.field,
            decoration: const InputDecoration(
              isDense: true,
              border: OutlineInputBorder(),
            ),
            isExpanded: true,
            items: CollectionSortField.values.map((field) {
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
                  () => _sort = CollectionSort(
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
          child: DropdownButtonFormField<CollectionSortDirection>(
            value: _sort.direction,
            decoration: const InputDecoration(
              isDense: true,
              border: OutlineInputBorder(),
            ),
            items: CollectionSortDirection.values.map((dir) {
              return DropdownMenuItem(
                value: dir,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      dir == CollectionSortDirection.ascending
                          ? Icons.arrow_upward
                          : Icons.arrow_downward,
                      size: 18,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      dir == CollectionSortDirection.ascending ? 'Asc' : 'Desc',
                    ),
                  ],
                ),
              );
            }).toList(),
            onChanged: (val) {
              if (val != null) {
                setState(
                  () => _sort = CollectionSort(
                    field: _sort.field,
                    direction: val,
                  ),
                );
                _applyChanges();
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildLogicalTypeMultiSelect() {
    return Wrap(
      spacing: 8,
      children: LogicalType.values.map((type) {
        final isSelected = _filter.logicalTypes?.contains(type) ?? false;
        return FilterChip(
          label: Text(_getLogicalTypeLabel(type)),
          selected: isSelected,
          onSelected: (selected) {
            final currentList = List<LogicalType>.from(
              _filter.logicalTypes ?? [],
            );
            if (selected) {
              currentList.add(type);
            } else {
              currentList.remove(type);
            }

            setState(
              () => _filter = _copyFilterWith(
                logicalTypes: currentList.isEmpty ? null : currentList,
              ),
            );
            _applyChanges();
          },
        );
      }).toList(),
    );
  }

  // ==========================================
  // HELPER: COPY FILTER
  // ==========================================

  CollectionFilter _copyFilterWith({
    String? searchQuery,
    List<LogicalType>? logicalTypes,
    int? minProgress,
    int? maxProgress,
    int? minCachedNewPrice,
    int? maxCachedNewPrice,
    int? minCachedUsedPrice,
    int? maxCachedUsedPrice,
    DateTime? minCreatedAt,
    DateTime? maxCreatedAt,
    DateTime? minUpdatedAt,
    DateTime? maxUpdatedAt,
  }) {
    return CollectionFilter(
      // Persist contextual filters that shouldn't be overwritten by user
      currentRootId: _filter.currentRootId,
      catalogId: _filter.catalogId,
      minRelativeDepth: _filter.minRelativeDepth,
      maxRelativeDepth: _filter.maxRelativeDepth,

      // Update mutable user filters
      searchQuery: searchQuery ?? _filter.searchQuery,
      logicalTypes: logicalTypes ?? _filter.logicalTypes,
      minProgress: minProgress ?? _filter.minProgress,
      maxProgress: maxProgress ?? _filter.maxProgress,
      minCachedNewPrice: minCachedNewPrice ?? _filter.minCachedNewPrice,
      maxCachedNewPrice: maxCachedNewPrice ?? _filter.maxCachedNewPrice,
      minCachedUsedPrice: minCachedUsedPrice ?? _filter.minCachedUsedPrice,
      maxCachedUsedPrice: maxCachedUsedPrice ?? _filter.maxCachedUsedPrice,
      minCreatedAt: minCreatedAt ?? _filter.minCreatedAt,
      maxCreatedAt: maxCreatedAt ?? _filter.maxCreatedAt,
      minUpdatedAt: minUpdatedAt ?? _filter.minUpdatedAt,
      maxUpdatedAt: maxUpdatedAt ?? _filter.maxUpdatedAt,
    );
  }
}
