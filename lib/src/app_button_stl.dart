import 'app_stl.dart';

import 'package:flutter/widgets.dart' show VoidCallback;

/// Base contract for button widgets.
abstract class AppButtonStl extends AppStl {
  /// Callback invoked when the button is pressed.
  final VoidCallback? onTap;

  const AppButtonStl({super.key, this.onTap});
}
