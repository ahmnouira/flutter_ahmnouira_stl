import 'app_autocomplete_stl.dart';

/// Prop contract for an autocomplete field with selectable suggestions.
abstract class AppAutocompleteFieldStl extends AppAutocompleteStl {
  /// Available suggestion values.
  final List<String> list;

  /// Callback invoked when a suggestion is selected.
  final void Function(String value) onSelect;

  /// Current field value.
  final String value;

  const AppAutocompleteFieldStl({
    super.key,
    required this.onSelect,
    required this.list,
    required this.value,
    required super.controller,
  });
}
