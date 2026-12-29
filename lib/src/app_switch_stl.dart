import 'app_stl.dart.dart';

abstract class AppSwitchStl extends AppStl {
  final bool? value;
  final void Function({required bool value})? onChanged;
  const AppSwitchStl({super.key, this.value = false, this.onChanged});
}
