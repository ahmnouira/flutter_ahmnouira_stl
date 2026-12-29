import 'app_text_stl.dart';

import 'package:flutter/material.dart';

abstract class AppAlertStl extends AppTextStl {
  final Widget? child;
  final Function(BuildContext context) onTap;

  const AppAlertStl({
    super.key,
    required super.text,
    required this.onTap,
    this.child,
  });
}
