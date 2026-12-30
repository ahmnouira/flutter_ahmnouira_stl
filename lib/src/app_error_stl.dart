import 'package:flutter/widgets.dart' show VoidCallback;

import 'app_stl.dart';

/// Prop contract for an error state with an optional retry action.
abstract class AppErrorStl extends AppStl {
  /// Optional error message.
  final String? error;

  /// Optional callback to retry the failed operation.
  final VoidCallback? retry;

  const AppErrorStl({super.key, required this.error, this.retry});
}
