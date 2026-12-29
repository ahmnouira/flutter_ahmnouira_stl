import 'package:flutter/material.dart' show Color, Gradient;

import 'app_button_text_stl.dart';

/// Contract for a styled labelled button.
abstract class AppSearchButtonStl extends AppButtonTextStl {
  final Color? bgColor;
  final Gradient? gradient;
  final Color? textColor;

  const AppSearchButtonStl({
    super.key,
    super.onTap,
    super.text = '',
    super.loading = false,
    this.bgColor,
    this.gradient,
    this.textColor,
  });
}
