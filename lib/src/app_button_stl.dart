import 'package:flutter/material.dart' show StatelessWidget, VoidCallback;

/// Base contract for button widgets.
abstract class AppButtonStl extends StatelessWidget {
  /// Callback invoked when the button is pressed.
  final VoidCallback? onTap;

  const AppButtonStl({super.key, this.onTap});
}
