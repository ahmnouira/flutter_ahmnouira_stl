import 'app_stl.dart';

/// Contract for a login screen widget.
abstract class AppLoginStl extends AppStl {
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
