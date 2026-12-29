import 'app_select_stl.dart';

/// Contract for a single filter control.
abstract class AppFilterStl extends AppSelectStl {
  /// The filter value.
  final String filter;

  const AppFilterStl({
    super.key,
    required this.filter,
    required super.selected,
    required super.onChanged,
  });
}
