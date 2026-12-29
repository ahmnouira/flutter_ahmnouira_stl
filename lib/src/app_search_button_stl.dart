import 'package:ahmnouira_stl/ahmnouira_stl.dart';
import 'package:flutter/material.dart' show Color, Gradient;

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
