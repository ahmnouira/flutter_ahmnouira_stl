import 'app_stl.dart';

/// Prop contract for a subtitle widget.
abstract class AppSubTitleStl extends AppStl {
  /// Subtitle text.
  final String subtitle;
  const AppSubTitleStl({super.key, required this.subtitle});
}
