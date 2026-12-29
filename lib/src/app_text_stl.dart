import 'app_stl.dart';

/// Contract for a plain text widget.
abstract class AppTextStl extends AppStl {
  /// The text to display.
  final String text;

  const AppTextStl({super.key, required this.text});
}
