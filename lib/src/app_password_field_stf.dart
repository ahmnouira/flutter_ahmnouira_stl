import 'package:flutter/cupertino.dart';

abstract class AppPasswordFieldStf extends StatefulWidget {
  final Function(String value) onChange;
  final bool showLabel;
  final String? placeholder;
  final String? label;
  final String? value;

  const AppPasswordFieldStf({
    super.key,
    required this.onChange,
    this.showLabel = true,
    this.label,
    this.placeholder = 'Password',
    this.value,
  });
}
