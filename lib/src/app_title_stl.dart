import 'app_stl.dart';

/// Contract for a title/heading widget.
abstract class AppTitleStl extends AppStl {
  /// The title text.
  final String title;

  const AppTitleStl({super.key, required this.title});
}
