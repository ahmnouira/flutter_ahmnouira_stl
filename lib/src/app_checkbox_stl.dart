import 'app_stl.dart';

/// Contract for a checkbox/toggle selection widget.
abstract class AppCheckboxStl extends AppStl {
  final bool checked;
  final void Function({required bool checked}) onChanged;
  const AppCheckboxStl({
    super.key,
    required this.checked,
    required this.onChanged,
  });
}
