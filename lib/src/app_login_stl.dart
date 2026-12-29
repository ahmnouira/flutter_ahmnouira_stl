import 'package:flutter/material.dart' show StatelessWidget;

/// Contract for a login screen widget.
abstract class AppLoginStl extends StatelessWidget {
  final String error;
  final bool isLogin;
  final bool submitting;
  final void Function() onSubmit;
  final void Function()? onGoogle;
  final void Function()? onApple;

  const AppLoginStl({
    super.key,
    required this.error,
    required this.submitting,
    this.isLogin = true,
    this.onApple,
    this.onGoogle,
    required this.onSubmit,
  });
}
