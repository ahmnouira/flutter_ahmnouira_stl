import 'app_button_stl.dart';

/// Contract for a button with a loading state.
abstract class AppButtonLoadingStl extends AppButtonStl {
  final bool loading;

  const AppButtonLoadingStl({super.key, super.onTap, required this.loading});
}
