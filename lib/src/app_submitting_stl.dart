import 'package:flutter/material.dart';

abstract class AppSubmittingStl extends StatelessWidget {
  final VoidCallback? onSubmit;
  final bool? submitting;
  const new({super.key, this.onSubmit, this.submitting});
}
