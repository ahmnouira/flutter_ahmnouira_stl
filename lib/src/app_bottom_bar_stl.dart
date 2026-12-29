import 'app_stl.dart.dart';
import 'models/app_bottom_navigator.dart';

abstract class AppBottomBarStl extends AppStl {
  final int currentIndex;
  final void Function(int) onTap;
  final List<AppBottomNavigatorItem> items;

  const AppBottomBarStl({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });
}
