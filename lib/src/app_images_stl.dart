import 'package:flutter/widgets.dart' show VoidCallback;

import 'app_stl.dart';

/// Prop contract for a collection of images with a delete action.
abstract class AppImagesStl extends AppStl {
  /// The images to display.
  final List<dynamic> images;

  /// Callback invoked when the collection's delete action is triggered.
  final VoidCallback onDelete;

  const AppImagesStl({super.key, required this.images, required this.onDelete});
}
