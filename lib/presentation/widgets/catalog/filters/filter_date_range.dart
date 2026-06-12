import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// A custom widget mimicking the Price slider layout, but for Dates.
/// Contains a RangeSlider mapping to timestamps, and two tapable fields for the calendar.
class FilterDateRange extends StatefulWidget {
  final DateTime? minDate;
  final DateTime? maxDate;
  final Function(DateTime?, DateTime?) onDatesChanged;

  const FilterDateRange({
    super.key,
    required this.minDate,
    required this.maxDate,
    required this.onDatesChanged,
  });

  @override
  State<FilterDateRange> createState() => _FilterDateRangeState();
}

class _FilterDateRangeState extends State<FilterDateRange> {
  late double _minLimitMs;
  late double _maxLimitMs;
  late double _currentMinMs;
  late double _currentMaxMs;

  @override
  void initState() {
    super.initState();
    // Setting sensible limits for the slider (e.g., Year 2000 to Now)
    _minLimitMs = DateTime(2000).millisecondsSinceEpoch.toDouble();
    _maxLimitMs = DateTime.now().millisecondsSinceEpoch.toDouble();
    _syncFromWidget();
  }

  @override
  void didUpdateWidget(covariant FilterDateRange oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.minDate != oldWidget.minDate ||
        widget.maxDate != oldWidget.maxDate) {
      _syncFromWidget();
    }
  }

  void _syncFromWidget() {
    setState(() {
      _currentMinMs =
          widget.minDate?.millisecondsSinceEpoch.toDouble() ?? _minLimitMs;
      _currentMaxMs =
          widget.maxDate?.millisecondsSinceEpoch.toDouble() ?? _maxLimitMs;
    });
  }

  void _syncToParent() {
    final minSelected = _currentMinMs > _minLimitMs
        ? DateTime.fromMillisecondsSinceEpoch(_currentMinMs.toInt())
        : null;

    final maxSelected = _currentMaxMs < _maxLimitMs
        ? DateTime.fromMillisecondsSinceEpoch(_currentMaxMs.toInt())
        : null;

    widget.onDatesChanged(minSelected, maxSelected);
  }

  Future<void> _pickDate(bool isMin) async {
    final initialDate = isMin
        ? (widget.minDate ?? DateTime.now())
        : (widget.maxDate ?? DateTime.now());

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      if (isMin) {
        // Ensure min doesn't exceed max
        if (picked.millisecondsSinceEpoch > _currentMaxMs) return;
        setState(
          () => _currentMinMs = picked.millisecondsSinceEpoch.toDouble(),
        );
      } else {
        // Ensure max isn't below min
        if (picked.millisecondsSinceEpoch < _currentMinMs) return;
        setState(
          () => _currentMaxMs = picked.millisecondsSinceEpoch.toDouble(),
        );
      }
      _syncToParent();
    }
  }

  @override
  Widget build(BuildContext context) {
    final format = DateFormat('yyyy-MM-dd');

    return Row(
      children: [
        // Minimum Date Box
        Expanded(
          flex: 3,
          child: InkWell(
            onTap: () => _pickDate(true),
            child: InputDecorator(
              decoration: const InputDecoration(
                isDense: true,
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 4,
                  vertical: 8,
                ),
              ),
              child: Text(
                widget.minDate != null
                    ? format.format(widget.minDate!)
                    : 'From',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: widget.minDate != null ? Colors.black : Colors.grey,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ),

        // Date Range Slider
        Expanded(
          flex: 5,
          child: RangeSlider(
            min: _minLimitMs,
            max: _maxLimitMs,
            values: RangeValues(_currentMinMs, _currentMaxMs),
            onChanged: (values) {
              setState(() {
                _currentMinMs = values.start;
                _currentMaxMs = values.end;
              });
            },
            onChangeEnd: (_) => _syncToParent(),
          ),
        ),

        // Maximum Date Box
        Expanded(
          flex: 3,
          child: InkWell(
            onTap: () => _pickDate(false),
            child: InputDecorator(
              decoration: const InputDecoration(
                isDense: true,
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 4,
                  vertical: 8,
                ),
              ),
              child: Text(
                widget.maxDate != null ? format.format(widget.maxDate!) : 'To',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: widget.maxDate != null ? Colors.black : Colors.grey,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
