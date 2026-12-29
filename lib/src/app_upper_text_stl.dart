import 'package:ahmnouira_stl/ahmnouira_stl.dart';

abstract class AppUpperTextStl extends AppTextStl {
  final bool upper;
  const AppUpperTextStl({super.key, required super.text, this.upper = true});

  const AppUpperTextStl.no({
    super.key,
    required super.text,
    this.upper = false,
  });
}
