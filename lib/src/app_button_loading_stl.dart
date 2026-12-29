import 'package:ahmnouira_stl/ahmnouira_stl.dart';

abstract class AppButtonLoadingStl extends AppButtonStl {
  final bool loading;

  const AppButtonLoadingStl({super.key, super.onTap, required this.loading});
}
