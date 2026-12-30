import 'app_stl.dart';

/// Contract for a label widget.
abstract class AppLabelStl extends AppStl {
  final String label;
  const AppLabelStl({super.key, required this.label});
}
