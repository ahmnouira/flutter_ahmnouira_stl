import 'app_avatar_stl.dart';

/// Contract for an avatar widget with a loading state.
abstract class AppAvatarLoadingStl extends AppAvatarStl {
  const AppAvatarLoadingStl({
    super.key,
    required super.avatar,
    required super.size,
  });
}
