import 'package:flutter/material.dart';

abstract class AppChangeStl extends StatelessWidget {
  final void Function(String value)? onChange;
  final String value;

  const AppChangeStl({super.key, required this.value, this.onChange});
}
