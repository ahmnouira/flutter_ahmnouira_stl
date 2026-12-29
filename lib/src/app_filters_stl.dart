import 'app_select_stl.dart';

abstract class AppFiltersStl extends AppSelectStl {
  final List<String> filters;

  const AppFiltersStl({
    super.key,
    required this.filters,
    required super.selected,
    required super.onChanged,
  });
}
