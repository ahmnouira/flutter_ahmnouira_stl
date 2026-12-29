import 'package:flutter/material.dart';

abstract class AppMainTabStl extends StatelessWidget {
  final bool usePageView;
  final bool switchFeature;

  const AppMainTabStl({
    super.key,
    this.usePageView = true,
    this.switchFeature = false,
  });
}
