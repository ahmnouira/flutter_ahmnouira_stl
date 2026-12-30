import 'app_stl.dart';

/// Prop contract for a widget that receives a list of sites.
abstract class AppSitesStl extends AppStl {
  /// Site values passed to the concrete widget.
  final List<String> sites;

  const AppSitesStl({super.key, required this.sites});
}
