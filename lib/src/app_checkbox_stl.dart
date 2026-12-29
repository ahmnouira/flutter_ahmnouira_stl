import 'package:flutter/material.dart';

/// Contract for a checkbox/toggle selection widget.
abstract class AppCheckboxStl extends StatelessWidget {
  final bool checked;
  final void Function({required bool checked}) onChanged;
  const AppCheckboxStl({
    super.key,
    required this.checked,
    required this.onChanged,
  });
}
