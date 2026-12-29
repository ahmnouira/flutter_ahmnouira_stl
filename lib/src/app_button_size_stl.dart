import 'app_search_button_stl.dart';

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
