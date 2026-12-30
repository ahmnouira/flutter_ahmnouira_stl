import 'app_stl.dart';

/// Contract for a boolean value that can be changed.
abstract class AppChangeBoolStl extends AppStl {
  /// The current boolean value.
  final bool value;

  /// Callback invoked when the value changes.
  final void Function({required bool value}) onChanged;

  const AppChangeBoolStl({
    super.key,
    required this.value,
    required this.onChanged,
  });
}
