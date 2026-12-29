import 'app_stl.dart';

/// Contract for a switch/toggle widget.
abstract class AppSwitchStl extends AppStl {
  /// The current value of the switch.
  final bool? value;

  /// Callback invoked when the value changes.
  final void Function({required bool value})? onChanged;

  const AppSwitchStl({super.key, this.value = false, this.onChanged});
}
