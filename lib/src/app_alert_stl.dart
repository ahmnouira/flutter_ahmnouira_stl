import 'package:flutter/material.dart' show BuildContext, Widget;

import 'app_text_stl.dart';

/// Contract for a tappable widget that shows an alert.
abstract class AppAlertStl extends AppTextStl {
  /// Optional custom child rendered instead of plain text.
  final Widget? child;

  /// Callback invoked when the alert is triggered.
  final void Function(BuildContext context) onTap;

  const AppAlertStl({
    super.key,
    required super.text,
    required this.onTap,
    this.child,
  });
}
