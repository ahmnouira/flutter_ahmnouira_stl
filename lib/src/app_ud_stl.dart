import 'app_stl.dart';

/// Contract for update/delete action widgets.
abstract class AppUdStl extends AppStl {
  /// Callback invoked when the update action is triggered.
  final void Function()? onEdit;

  /// Callback invoked when the delete action is triggered.
  final void Function()? onDelete;

  const AppUdStl({super.key, this.onEdit, this.onDelete});
}
