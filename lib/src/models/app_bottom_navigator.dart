import 'package:flutter/material.dart' show Widget;

/// An item used by bottom-navigation contracts.
class AppBottomNavigatorItem {
  /// The icon for the item.
  final Widget icon;

  /// Optional label for the item.
  final String? label;

  /// Optional tooltip for the item.
  final String? tooltip;

  const AppBottomNavigatorItem({required this.icon, this.label, this.tooltip});
}
