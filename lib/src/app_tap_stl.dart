import 'app_stl.dart';

/// Contract for a tappable region with a loading state.
abstract class AppTapStl extends AppStl {
  /// Callback invoked when the widget is tapped.
  final void Function()? onTap;

  /// Whether the widget is in a loading state.
  final bool loading;

  const AppTapStl({super.key, this.onTap, this.loading = false});
}
