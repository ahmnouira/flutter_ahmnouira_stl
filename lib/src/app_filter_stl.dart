import 'app_select_stl.dart';

abstract class AppFilterStl extends AppSelectStl {
  final String filter;

  const AppFilterStl({
    super.key,
    required this.filter,
    required super.selected,
    required super.onChanged,
  });
}
