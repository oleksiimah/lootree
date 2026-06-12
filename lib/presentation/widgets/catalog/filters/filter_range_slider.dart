import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A synced widget containing a RangeSlider and two TextFields.
/// Enforces numeric input (including floats) and converts to int.
class FilterRangeSlider extends StatefulWidget {
  final int? minVal;
  final int? maxVal;
  final double maxLimit;

  /// Determines how floating point inputs are converted to integers.
  /// E.g., if you store prices in cents, set this to 100. Default is 1.
  final int conversionMultiplier;

  final Function(int?, int?) onChanged;

  const FilterRangeSlider({
    super.key,
    required this.minVal,
    required this.maxVal,
    required this.maxLimit,
    this.conversionMultiplier = 1,
    required this.onChanged,
  });

  @override
  State<FilterRangeSlider> createState() => _FilterRangeSliderState();
}

class _FilterRangeSliderState extends State<FilterRangeSlider> {
  late TextEditingController _minController;
  late TextEditingController _maxController;
  late double _currentMin;
  late double _currentMax;

  @override
  void initState() {
    super.initState();
    _minController = TextEditingController();
    _maxController = TextEditingController();
    _syncFromWidget();
  }

  @override
  void didUpdateWidget(covariant FilterRangeSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    // React to external resets (e.g., when the "Reset" button is pressed)
    if (widget.minVal != oldWidget.minVal ||
        widget.maxVal != oldWidget.maxVal) {
      _syncFromWidget();
    }
  }

  @override
  void dispose() {
    _minController.dispose();
    _maxController.dispose();
    super.dispose();
  }

  void _syncFromWidget() {
    _currentMin = widget.minVal != null
        ? widget.minVal! / widget.conversionMultiplier
        : 0.0;

    _currentMax = widget.maxVal != null
        ? widget.maxVal! / widget.conversionMultiplier
        : widget.maxLimit;

    _minController.text = widget.minVal != null
        ? _currentMin.toStringAsFixed(2).replaceAll('.00', '')
        : '';
    _maxController.text = widget.maxVal != null
        ? _currentMax.toStringAsFixed(2).replaceAll('.00', '')
        : '';
  }

  void _syncToParent() {
    final minInt = _currentMin > 0
        ? (_currentMin * widget.conversionMultiplier).round()
        : null;

    final maxInt = _currentMax < widget.maxLimit
        ? (_currentMax * widget.conversionMultiplier).round()
        : null;

    widget.onChanged(minInt, maxInt);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 70,
          child: TextField(
            controller: _minController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            // Allows only numbers and a single decimal point
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
            ],
            decoration: const InputDecoration(
              isDense: true,
              border: OutlineInputBorder(),
            ),
            onSubmitted: (val) {
              final parsed = double.tryParse(val);
              if (parsed != null && parsed >= 0 && parsed <= _currentMax) {
                setState(() => _currentMin = parsed);
                _syncToParent();
              } else {
                // Reset to valid UI state if input was garbage
                _syncFromWidget();
              }
            },
          ),
        ),
        Expanded(
          child: RangeSlider(
            min: 0,
            max: widget.maxLimit,
            values: RangeValues(_currentMin, _currentMax),
            onChanged: (values) {
              setState(() {
                _currentMin = values.start;
                _currentMax = values.end;
                _minController.text = _currentMin.toStringAsFixed(0);
                _maxController.text = _currentMax.toStringAsFixed(0);
              });
            },
            onChangeEnd: (_) => _syncToParent(),
          ),
        ),
        SizedBox(
          width: 70,
          child: TextField(
            controller: _maxController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
            ],
            decoration: const InputDecoration(
              isDense: true,
              border: OutlineInputBorder(),
            ),
            onSubmitted: (val) {
              final parsed = double.tryParse(val);
              if (parsed != null &&
                  parsed >= _currentMin &&
                  parsed <= widget.maxLimit) {
                setState(() => _currentMax = parsed);
                _syncToParent();
              } else {
                _syncFromWidget();
              }
            },
          ),
        ),
      ],
    );
  }
}
