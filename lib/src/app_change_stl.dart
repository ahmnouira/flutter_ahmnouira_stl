import 'app_stl.dart';

/// Contract for a value that can be changed.
abstract class AppChangeStl extends AppStl {
  /// The current value.
  final String value;

  /// Callback invoked when the value changes.
  final void Function(String value)? onChange;

  const AppChangeStl({super.key, required this.value, this.onChange});
}
