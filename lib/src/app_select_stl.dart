import 'package:flutter/material.dart';

abstract class AppSelectStl extends StatelessWidget {
  final String selected;
  final void Function(String selected) onChanged;

  const AppSelectStl({
    super.key,
    required this.selected,
    required this.onChanged,
  });
}
