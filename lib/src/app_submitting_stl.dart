import 'package:flutter/material.dart';

/// Contract for a submit action with a submitting/loading state.
abstract class AppSubmittingStl extends StatelessWidget {
  final VoidCallback? onSubmit;
  final bool? submitting;
  const AppSubmittingStl({super.key, this.onSubmit, this.submitting});
}
