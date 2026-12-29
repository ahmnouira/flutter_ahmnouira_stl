import 'package:flutter/material.dart' show StatelessWidget;

/// Contract for a single-select widget.
abstract class AppSelectStl extends StatelessWidget {
  /// The currently selected value.
  final String selected;

  /// Callback invoked with the newly selected value.
  final void Function(String selected) onChanged;

  const AppSelectStl({
    super.key,
    required this.selected,
    required this.onChanged,
  });
}
