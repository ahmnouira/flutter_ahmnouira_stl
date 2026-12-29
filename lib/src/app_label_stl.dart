import 'package:flutter/material.dart';

/// Contract for a label widget.
abstract class AppLabelStl extends StatelessWidget {
  final String label;
  const AppLabelStl({super.key, required this.label});
}
