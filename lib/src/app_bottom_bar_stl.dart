import 'app_stl.dart';
import 'models/app_bottom_navigator.dart';

/// Contract for a bottom navigation bar.
abstract class AppBottomBarStl extends AppStl {
  /// The index of the currently selected item.
  final int currentIndex;

  /// Callback invoked when an item is selected.
  final void Function(int) onTap;

  /// The navigation items.
  final List<AppBottomNavigatorItem> items;

  const AppBottomBarStl({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });
}
