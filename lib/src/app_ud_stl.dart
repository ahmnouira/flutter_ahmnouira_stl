import 'package:flutter/material.dart';

abstract class AppUdStl extends StatelessWidget {
  final void Function()? onEdit;
  final void Function()? onDelete;

  const AppUdStl({super.key, this.onEdit, this.onDelete});
}
