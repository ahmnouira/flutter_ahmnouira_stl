import 'app_stl.dart';

import 'package:flutter/widgets.dart' show VoidCallback;

/// Contract for a submit action with a submitting/loading state.
abstract class AppSubmittingStl extends AppStl {
  final VoidCallback? onSubmit;
  final bool? submitting;
  const AppSubmittingStl({super.key, this.onSubmit, this.submitting});
}
