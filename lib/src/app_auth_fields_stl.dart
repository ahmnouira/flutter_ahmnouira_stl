import 'package:flutter/material.dart'
    show StatelessWidget, TextEditingController;

/// Contract for a set of authentication fields (e.g. email and password).
abstract class AppAuthFieldsStl extends StatelessWidget {
  final TextEditingController email;
  final TextEditingController password;

  const AppAuthFieldsStl({
    super.key,
    required this.email,
    required this.password,
  });
}
