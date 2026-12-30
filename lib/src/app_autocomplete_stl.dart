import 'package:flutter/widgets.dart' show TextEditingController;

import 'app_stl.dart';

/// Prop contract for an autocomplete widget.
abstract class AppAutocompleteStl extends AppStl {
  /// Controller for the input text.
  final TextEditingController controller;

  /// Optional field label.
  final String? label;

  /// Optional input placeholder.
  final String? placeholder;

  const AppAutocompleteStl({
    super.key,
    required this.controller,
    this.label,
    this.placeholder,
  });
}
