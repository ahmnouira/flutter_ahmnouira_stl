import 'package:flutter/material.dart';

abstract class AppAvatarStl extends StatelessWidget {
  final double size;
  final String avatar;

  const AppAvatarStl({super.key, required this.avatar, required this.size});
}
