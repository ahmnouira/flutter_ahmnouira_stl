import 'package:flutter/material.dart';

/// Contract for a users search widget.
abstract class AppUsersSearchStl extends StatelessWidget {
  final String field;
  final bool byName;

  const AppUsersSearchStl({
    super.key,
    required this.field,
    required this.byName,
  });
}
