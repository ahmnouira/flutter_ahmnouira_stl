import 'package:flutter/material.dart' show StatelessWidget;

/// Contract for an avatar widget.
abstract class AppAvatarStl extends StatelessWidget {
  /// Diameter of the avatar.
  final double size;

  /// The avatar source (e.g. an image URL or asset key).
  final String avatar;

  const AppAvatarStl({super.key, required this.avatar, required this.size});
}
