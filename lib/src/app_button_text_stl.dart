import 'package:ahmnouira_stl/src/app_button_stl.dart';

abstract class AppButtonTextStl extends AppButtonStl {
  final String text;
  final bool loading;

  const AppButtonTextStl({
    super.key,
    super.onTap,
    this.text = '',
    this.loading = false,
  });
}
