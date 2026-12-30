import 'app_stl.dart';

/// Contract for a single-select widget.
abstract class AppSelectStl extends AppStl {
  /// The currently selected value.
  final String selected;

  /// Callback invoked with the newly selected value.
  final void Function(String selected) onChanged;

  const AppSelectStl({
    super.key,
    required this.selected,
    required this.onChanged,
  });
}
