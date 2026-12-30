import 'package:flutter/widgets.dart' show Widget;

import 'app_button_loading_stl.dart';

/// Prop contract for a dialog with loading and status-message props.
abstract class AppDialogBaseStl extends AppButtonLoadingStl {
  /// Error message content.
  final String error;

  /// Success message content.
  final String success;

  /// Dialog body supplied by the concrete implementation.
  final Widget child;

  /// Whether the dialog should show its title.
  final bool showTitle;

  const AppDialogBaseStl({
    super.key,
    required this.error,
    required this.success,
    required this.child,
    required this.showTitle,
    required super.loading,
    super.onTap,
  });
}
