import 'package:flutter/material.dart';
import '../../../../domain/entities/enums.dart';
import '../../../../domain/repositories/catalog_repository.dart';

// Extracted filter components
import 'filters/filter_tri_state_toggle.dart';
import 'filters/filter_range_slider.dart';
import 'filters/filter_date_range.dart';

/// A reusable bottom sheet for filtering and sorting Catalog Items.
/// Applies changes immediately via [onFilterChanged].
class CatalogFilterBottomSheet extends StatefulWidget {
  final CatalogFilter currentFilter;
  final CatalogSort currentSort;
  final Function(CatalogFilter, CatalogSort) onFilterChanged;

  const CatalogFilterBottomSheet({
    super.key,
    required this.currentFilter,
    required this.currentSort,
    required this.onFilterChanged,
  });

  /// Helper method to show the bottom sheet globally
  static void show(
    BuildContext context, {
    required CatalogFilter currentFilter,
    required CatalogSort currentSort,
    required Function(CatalogFilter, CatalogSort) onFilterChanged,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: CatalogFilterBottomSheet(
          currentFilter: currentFilter,
          currentSort: currentSort,
          onFilterChanged: onFilterChanged,
        ),
      ),
    );
  }

  @override
  State<CatalogFilterBottomSheet> createState() =>
      _CatalogFilterBottomSheetState();
}

class _CatalogFilterBottomSheetState extends State<CatalogFilterBottomSheet> {
  late CatalogFilter _filter;
  late CatalogSort _sort;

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

  /// Triggers the callback to update the BLoC immediately
  void _applyChanges() {
    widget.onFilterChanged(_filter, _sort);
  }

  /// Resets all filters to their default business logic state
  void _resetAll() {
    setState(() {
      // Default business rule: show only non-archived items by default
      _filter = const CatalogFilter(isArchived: false);
      _sort = const CatalogSort(
        field: CatalogSortField.createdAt,
        direction: SortDirection.descending,
      );
    });
    _applyChanges();
  }

  // ==========================================
  // ENUM FORMATTERS
  // ==========================================

  String _getSortFieldLabel(CatalogSortField field) {
    switch (field) {
      case CatalogSortField.name:
        return 'Name';
      case CatalogSortField.itemCode:
        return 'Item Code';
      case CatalogSortField.createdAt:
        return 'Date Created';
      case CatalogSortField.updatedAt:
        return 'Date Updated';
      case CatalogSortField.newPrice:
        return 'New Price';
      case CatalogSortField.usedPrice:
        return 'Used Price';
      case CatalogSortField.defaultPurchasePrice:
        return 'Default Purchase Price';
      case CatalogSortField.defaultSellPrice:
        return 'Default Sell Price';
      case CatalogSortField.totalInventoryCount:
        return 'Total Inventory';
      case CatalogSortField.uniqueCollectionCount:
        return 'Unique Collections';
      case CatalogSortField.totalCollectionCount:
        return 'Total Collections';
      case CatalogSortField.uniqueChildrenCount:
        return 'Unique Children';
      case CatalogSortField.totalChildrenCount:
        return 'Total Children';
      case CatalogSortField.totalParentCount:
        return 'Total Parents';
    }
  }

  String _getSourceTypeLabel(SourceType type) {
    switch (type) {
      case SourceType.manual:
        return 'Manual';
      case SourceType.apiRebrickable:
        return 'API (Rebrickable)';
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

                _buildSectionTitle('New Price Range'),
                FilterRangeSlider(
                  minVal: _filter.minNewPrice,
                  maxVal: _filter.maxNewPrice,
                  maxLimit: 10000,
                  onChanged: (min, max) {
                    setState(
                      () => _filter = _copyFilterWith(
                        minNewPrice: min,
                        maxNewPrice: max,
                      ),
                    );
                    _applyChanges();
                  },
                ),
                const SizedBox(height: 16),

                _buildSectionTitle('Used Price Range'),
                FilterRangeSlider(
                  minVal: _filter.minUsedPrice,
                  maxVal: _filter.maxUsedPrice,
                  maxLimit: 10000,
                  onChanged: (min, max) {
                    setState(
                      () => _filter = _copyFilterWith(
                        minUsedPrice: min,
                        maxUsedPrice: max,
                      ),
                    );
                    _applyChanges();
                  },
                ),
                const SizedBox(height: 16),

                _buildSectionTitle('Default Purchase Price'),
                FilterRangeSlider(
                  minVal: _filter.minDefaultPurchasePrice,
                  maxVal: _filter.maxDefaultPurchasePrice,
                  maxLimit: 10000,
                  onChanged: (min, max) {
                    setState(
                      () => _filter = _copyFilterWith(
                        minDefaultPurchasePrice: min,
                        maxDefaultPurchasePrice: max,
                      ),
                    );
                    _applyChanges();
                  },
                ),
                const SizedBox(height: 16),

                _buildSectionTitle('Default Sell Price'),
                FilterRangeSlider(
                  minVal: _filter.minDefaultSellPrice,
                  maxVal: _filter.maxDefaultSellPrice,
                  maxLimit: 10000,
                  onChanged: (min, max) {
                    setState(
                      () => _filter = _copyFilterWith(
                        minDefaultSellPrice: min,
                        maxDefaultSellPrice: max,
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

                _buildSectionTitle('Source Types'),
                _buildSourceTypeMultiSelect(),

                const Divider(height: 32),

                _buildSectionTitle('Photo Status'),
                FilterTriStateToggle(
                  value: _filter.hasPhoto,
                  onChanged: (val) {
                    setState(() => _filter = _copyFilterWith(hasPhoto: val));
                    _applyChanges();
                  },
                ),

                const Divider(height: 32),

                _buildSectionTitle('Archive Status'),
                FilterTriStateToggle(
                  value: _filter.isArchived,
                  trueLabel: 'Archived',
                  falseLabel: 'Active',
                  onChanged: (val) {
                    setState(() => _filter = _copyFilterWith(isArchived: val));
                    _applyChanges();
                  },
                ),

                const SizedBox(height: 64), // Bottom padding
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
          child: DropdownButtonFormField<CatalogSortField>(
            value: _sort.field,
            decoration: const InputDecoration(
              isDense: true,
              border: OutlineInputBorder(),
            ),
            isExpanded: true,
            items: CatalogSortField.values.map((field) {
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
                  () => _sort = CatalogSort(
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
          child: DropdownButtonFormField<SortDirection>(
            value: _sort.direction,
            decoration: const InputDecoration(
              isDense: true,
              border: OutlineInputBorder(),
            ),
            items: SortDirection.values.map((dir) {
              return DropdownMenuItem(
                value: dir,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      dir == SortDirection.ascending
                          ? Icons.arrow_upward
                          : Icons.arrow_downward,
                      size: 18,
                    ),
                    const SizedBox(width: 4),
                    Text(dir == SortDirection.ascending ? 'Asc' : 'Desc'),
                  ],
                ),
              );
            }).toList(),
            onChanged: (val) {
              if (val != null) {
                setState(
                  () => _sort = CatalogSort(field: _sort.field, direction: val),
                );
                _applyChanges();
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSourceTypeMultiSelect() {
    return Wrap(
      spacing: 8,
      children: SourceType.values.map((type) {
        final isSelected = _filter.sourceTypes?.contains(type) ?? false;
        return FilterChip(
          label: Text(_getSourceTypeLabel(type)),
          selected: isSelected,
          onSelected: (selected) {
            final currentList = List<SourceType>.from(
              _filter.sourceTypes ?? [],
            );
            if (selected) {
              currentList.add(type);
            } else {
              currentList.remove(type);
            }

            setState(
              () => _filter = _copyFilterWith(
                sourceTypes: currentList.isEmpty ? null : currentList,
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

  CatalogFilter _copyFilterWith({
    String? searchQuery,
    List<String>? tags,
    List<SourceType>? sourceTypes,
    bool? hasPhoto,
    int? minNewPrice,
    int? maxNewPrice,
    int? minUsedPrice,
    int? maxUsedPrice,
    int? minDefaultPurchasePrice,
    int? maxDefaultPurchasePrice,
    int? minDefaultSellPrice,
    int? maxDefaultSellPrice,
    bool? isArchived,
    DateTime? minCreatedAt,
    DateTime? maxCreatedAt,
    DateTime? minUpdatedAt,
    DateTime? maxUpdatedAt,
  }) {
    return CatalogFilter(
      searchQuery: searchQuery ?? _filter.searchQuery,
      tags: tags ?? _filter.tags,
      sourceTypes: sourceTypes ?? _filter.sourceTypes,
      hasPhoto: hasPhoto,
      minNewPrice: minNewPrice ?? _filter.minNewPrice,
      maxNewPrice: maxNewPrice ?? _filter.maxNewPrice,
      minUsedPrice: minUsedPrice ?? _filter.minUsedPrice,
      maxUsedPrice: maxUsedPrice ?? _filter.maxUsedPrice,
      minDefaultPurchasePrice:
          minDefaultPurchasePrice ?? _filter.minDefaultPurchasePrice,
      maxDefaultPurchasePrice:
          maxDefaultPurchasePrice ?? _filter.maxDefaultPurchasePrice,
      minDefaultSellPrice: minDefaultSellPrice ?? _filter.minDefaultSellPrice,
      maxDefaultSellPrice: maxDefaultSellPrice ?? _filter.maxDefaultSellPrice,
      isArchived: isArchived,
      minCreatedAt: minCreatedAt ?? _filter.minCreatedAt,
      maxCreatedAt: maxCreatedAt ?? _filter.maxCreatedAt,
      minUpdatedAt: minUpdatedAt ?? _filter.minUpdatedAt,
      maxUpdatedAt: maxUpdatedAt ?? _filter.maxUpdatedAt,
    );
  }
}
