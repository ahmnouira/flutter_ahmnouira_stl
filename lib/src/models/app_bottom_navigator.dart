import 'package:flutter/material.dart' show Widget;

class AppBottomNavigatorItem {
  final Widget icon;
  final String? label;
  final String? tooltip;

  AppBottomNavigatorItem({required this.icon, this.label, this.tooltip});
}
