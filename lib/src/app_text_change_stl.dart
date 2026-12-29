import 'package:flutter/material.dart' show TextEditingController;

import 'app_stl.dart';

/// Contract for a text input backed by a [TextEditingController].
abstract class AppTextChangeStl extends AppStl {
  /// The text controller for the field.
  final TextEditingController controller;

  /// Callback invoked when the text changes.
  final void Function(String value)? onChange;

  const AppTextChangeStl({
    super.key,
    required this.controller,
    required this.onChange,
  });
}
