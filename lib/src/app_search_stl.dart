import 'package:flutter/material.dart';

abstract class AppSearchStl extends StatelessWidget {
  final String? search;
  final bool page;
  final bool fromTop;
  const AppSearchStl({
    super.key,
    this.search,
    this.page = true,
    this.fromTop = false,
  });

  const AppSearchStl.tab({
    super.key,
    this.search,
    this.page = false,
    this.fromTop = false,
  });
}
