import 'app_stl.dart';

/// Contract for a main tab scaffold.
abstract class AppMainTabStl extends AppStl {
  /// Whether pages are rendered with a [PageView]-based approach.
  final bool usePageView;

  /// Reserved flag for toggling additional features.
  final bool switchFeature;

  const AppMainTabStl({
    super.key,
    this.usePageView = true,
    this.switchFeature = false,
  });
}
