import 'package:flutter/material.dart' show StatelessWidget;

abstract class AppChangeBoolStl extends StatelessWidget {
  final void Function({required bool value}) onChanged;
  final bool value;

  const AppChangeBoolStl({
    super.key,
    required this.value,
    required this.onChanged,
  });
}
