import 'package:flutter/widgets.dart' show Widget;

import 'app_stl.dart';

/// Prop contract for a widget that receives a required child.
abstract class AppChildStl extends AppStl {
  /// The child widget supplied to the concrete implementation.
  final Widget child;
  const AppChildStl({super.key, required this.child});
}
