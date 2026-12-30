import 'app_stl.dart';

/// Contract for an edit action widget.
abstract class AppEditStl extends AppStl {
  /// Callback invoked when the edit action is triggered.
  final void Function()? onEdit;

  /// Whether the action is in a loading state.
  final bool loading;

  const AppEditStl({super.key, this.onEdit, this.loading = false});
}
