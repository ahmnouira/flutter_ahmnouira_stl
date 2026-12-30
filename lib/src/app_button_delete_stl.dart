import 'app_button_stl.dart';

/// Prop contract for a delete action button.
abstract class AppButtonDeleteStl extends AppButtonStl {
  /// Whether the button is disabled.
  final bool disabled;

  const AppButtonDeleteStl({
    super.key,
    required this.disabled,
    required super.onTap,
  });
}
