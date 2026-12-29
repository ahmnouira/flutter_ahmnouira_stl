import 'app_stl.dart.dart';

abstract class AppTapStl extends AppStl {
  final void Function()? onTap;
  final bool loading;

  const AppTapStl({super.key, this.onTap, this.loading = false});
}
