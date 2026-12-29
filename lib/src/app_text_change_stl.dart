import 'package:flutter/material.dart' show TextEditingController;

import 'app_stl.dart.dart';

abstract class AppTextChangeStl extends AppStl {
  final TextEditingController controller;
  final void Function(String value)? onChange;
  const AppTextChangeStl({
    super.key,
    required this.controller,
    required this.onChange,
  });
}
