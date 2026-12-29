import 'package:flutter/material.dart' show StatelessWidget;

/// Contract for update/delete action widgets.
abstract class AppUdStl extends StatelessWidget {
  /// Callback invoked when the update action is triggered.
  final void Function()? onEdit;

  /// Callback invoked when the delete action is triggered.
  final void Function()? onDelete;

  const AppUdStl({super.key, this.onEdit, this.onDelete});
}
