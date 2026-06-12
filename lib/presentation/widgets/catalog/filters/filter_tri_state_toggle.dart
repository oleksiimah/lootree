import 'package:flutter/material.dart';

/// A reusable 3-state toggle using ChoiceChips.
/// [value] is null for "All", true for option 1, false for option 2.
class FilterTriStateToggle extends StatelessWidget {
  final bool? value;
  final String trueLabel;
  final String falseLabel;
  final String allLabel;
  final Function(bool?) onChanged;

  const FilterTriStateToggle({
    super.key,
    required this.value,
    required this.onChanged,
    this.trueLabel = 'Yes',
    this.falseLabel = 'No',
    this.allLabel = 'All',
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8.0,
      children: [
        ChoiceChip(
          label: Text(allLabel),
          selected: value == null,
          onSelected: (selected) {
            if (selected) onChanged(null);
          },
        ),
        ChoiceChip(
          label: Text(trueLabel),
          selected: value == true,
          onSelected: (selected) {
            if (selected) onChanged(true);
          },
        ),
        ChoiceChip(
          label: Text(falseLabel),
          selected: value == false,
          onSelected: (selected) {
            if (selected) onChanged(false);
          },
        ),
      ],
    );
  }
}
