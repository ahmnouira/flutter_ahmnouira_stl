import 'app_stl.dart';

/// Prop contract for an asynchronous action widget.
abstract class AppActionStl extends AppStl {
  /// Callback that performs the action.
  final Future<void> Function() onAction;

  const AppActionStl({super.key, required this.onAction});
}
