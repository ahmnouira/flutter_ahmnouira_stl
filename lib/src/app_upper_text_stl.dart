import 'app_text_stl.dart';

/// Contract for uppercase (or case-preserving) text.
abstract class AppUpperTextStl extends AppTextStl {
  final bool upper;
  const AppUpperTextStl({super.key, required super.text, this.upper = true});

  const AppUpperTextStl.no({
    super.key,
    required super.text,
    this.upper = false,
  });
}
