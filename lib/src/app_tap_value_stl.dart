import 'app_stl.dart';

/// Prop contract for a tappable value with a loading state.
abstract class AppTapValueStl extends AppStl {
  /// Callback invoked with the value when tapped.
  final void Function(String value) onTap;

  /// Whether the action is currently loading.
  final bool loading;

  const AppTapValueStl({super.key, required this.onTap, this.loading = false});
}
