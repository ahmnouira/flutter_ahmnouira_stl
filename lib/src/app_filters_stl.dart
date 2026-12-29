import 'app_select_stl.dart';

/// Contract for a collection of filters.
abstract class AppFiltersStl extends AppSelectStl {
  /// The list of available filters.
  final List<String> filters;

  const AppFiltersStl({
    super.key,
    required this.filters,
    required super.selected,
    required super.onChanged,
  });
}
