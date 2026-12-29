import 'app_button_stl.dart';

/// Contract for a labelled button with a loading state.
abstract class AppButtonTextStl extends AppButtonStl {
  /// The button label.
  final String text;

  /// Whether the button is in a loading state.
  final bool loading;

  const AppButtonTextStl({
    super.key,
    super.onTap,
    this.text = '',
    this.loading = false,
  });
}
