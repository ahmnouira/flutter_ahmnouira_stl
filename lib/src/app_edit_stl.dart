import 'package:flutter/material.dart' show StatelessWidget;

/// Contract for an edit action widget.
abstract class AppEditStl extends StatelessWidget {
  /// Callback invoked when the edit action is triggered.
  final void Function()? onEdit;

  /// Whether the action is in a loading state.
  final bool loading;

  const AppEditStl({super.key, this.onEdit, this.loading = false});
}
