import 'app_search_button_stl.dart';

/// Contract for a sized, styled button.
abstract class AppButtonSizeStl extends AppSearchButtonStl {
  final double? height;
  final double? width;

  const AppButtonSizeStl({
    super.key,
    super.onTap,
    super.text = '',
    super.loading = false,
    super.bgColor,
    super.gradient,
    super.textColor,
    this.height = 40,
    this.width,
  });
}
