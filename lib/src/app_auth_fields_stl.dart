import 'package:flutter/material.dart'
    show StatelessWidget, TextEditingController;

abstract class AppAuthFieldsStl extends StatelessWidget {
  final TextEditingController email;
  final TextEditingController password;

  const AppAuthFieldsStl({
    super.key,
    required this.email,
    required this.password,
  });
}
