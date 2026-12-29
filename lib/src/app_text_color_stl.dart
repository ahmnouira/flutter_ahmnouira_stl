import 'package:ahmnouira_stl/ahmnouira_stl.dart' show AppTextStl;
import 'package:flutter/material.dart';

abstract class AppTextColorStl extends AppTextStl {
  final Color? color;
  const AppTextColorStl({super.key, required super.text, this.color});
}
