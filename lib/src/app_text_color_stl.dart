import 'package:flutter/widgets.dart' show Color;

import 'app_text_stl.dart';

/// Contract for coloured text.
abstract class AppTextColorStl extends AppTextStl {
  final Color? color;
  const AppTextColorStl({super.key, required super.text, this.color});
}
