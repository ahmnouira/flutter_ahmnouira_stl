import 'package:flutter/cupertino.dart' show StatefulWidget;

/// Contract for a password input field.
abstract class AppPasswordFieldStf extends StatefulWidget {
  /// Callback invoked with the current password value.
  final void Function(String value) onChange;

  /// Whether to show a label.
  final bool showLabel;

  /// Placeholder/hint text.
  final String? placeholder;

  /// Label text.
  final String? label;

  /// Initial value of the field.
  final String? value;

  const AppPasswordFieldStf({
    super.key,
    required this.onChange,
    this.showLabel = true,
    this.label,
    this.placeholder = 'Password',
    this.value,
  });
}
