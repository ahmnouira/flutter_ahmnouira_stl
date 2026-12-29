import 'package:flutter/material.dart' show StatelessWidget;

/// Base contract shared by every `App*Stl` widget.
///
/// Extend this class (or one of its subclasses) to define the UI once and
/// inherit the common design-system props.
abstract class AppStl extends StatelessWidget {
  const AppStl({super.key});
}
