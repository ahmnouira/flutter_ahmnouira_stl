import 'app_stl.dart';

/// Contract for a users search widget.
abstract class AppUsersSearchStl extends AppStl {
  final String field;
  final bool byName;

  const AppUsersSearchStl({
    super.key,
    required this.field,
    required this.byName,
  });
}
