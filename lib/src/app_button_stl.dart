import 'package:flutter/material.dart';

abstract class AppButtonStl extends StatelessWidget {
  final VoidCallback? onTap;

  const AppButtonStl({super.key, this.onTap});
}
