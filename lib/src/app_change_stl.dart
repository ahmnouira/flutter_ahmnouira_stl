import 'package:flutter/material.dart' show StatelessWidget;

/// Contract for a value that can be changed.
abstract class AppChangeStl extends StatelessWidget {
  /// The current value.
  final String value;

  /// Callback invoked when the value changes.
  final void Function(String value)? onChange;

  const AppChangeStl({super.key, required this.value, this.onChange});
}
