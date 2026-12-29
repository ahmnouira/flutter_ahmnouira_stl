import 'package:flutter/material.dart';

abstract class AppEditStl extends StatelessWidget {
  final void Function()? onEdit;
  final bool loading;

  const AppEditStl({super.key, this.onEdit, this.loading = false});
}
