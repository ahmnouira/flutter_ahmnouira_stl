import 'package:flutter/widgets.dart';

/// Contract for a dropdown selection widget.
abstract class AppDropdownStl extends StatelessWidget {
  final dynamic item;
  final String user;
  final bool smaller;
  final bool last;
  final void Function(dynamic value)? onSelect;
  final String? value;

  const AppDropdownStl({
    super.key,
    this.item,
    required this.user,
    this.smaller = false,
    this.last = false,
    this.onSelect,
    this.value,
  });
}
