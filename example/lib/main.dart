import 'package:ahmnouira_stl/ahmnouira_stl.dart';
import 'package:flutter/material.dart';

/// A concrete text widget. Only the UI is implemented here; the [text] prop
/// comes from the `AppTextStl` contract.
class AppText extends AppTextStl {
  const AppText({super.key, required super.text});

  @override
  Widget build(BuildContext context) {
    return Text(text, style: Theme.of(context).textTheme.bodyMedium);
  }
}

/// A concrete title widget.
class AppTitle extends AppTitleStl {
  const AppTitle({super.key, required super.title});

  @override
  Widget build(BuildContext context) {
    return Text(title, style: Theme.of(context).textTheme.headlineSmall);
  }
}

/// A concrete labelled button that inherits `text`, `loading`, and `onTap`.
class AppButton extends AppButtonTextStl {
  const AppButton({super.key, super.onTap, super.text, super.loading});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: loading ? null : onTap,
      child: loading
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(text),
    );
  }
}

/// A concrete password field. This is a stateful contract, so a [State] is
/// provided while the props (`onChange`, `placeholder`, `value`, ...) are
/// inherited.
class AppPasswordField extends AppPasswordFieldStf {
  const AppPasswordField({super.key, required super.onChange});

  @override
  State<AppPasswordFieldStf> createState() => _AppPasswordFieldState();
}

class _AppPasswordFieldState extends State<AppPasswordFieldStf> {
  late final TextEditingController _controller;
  bool _obscure = true;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value ?? '');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      obscureText: _obscure,
      onChanged: widget.onChange,
      decoration: InputDecoration(
        hintText: widget.placeholder,
        labelText: widget.showLabel ? (widget.label ?? 'Password') : null,
        border: const OutlineInputBorder(),
        suffixIcon: IconButton(
          icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
          onPressed: () => setState(() => _obscure = !_obscure),
        ),
      ),
    );
  }
}

/// A concrete filters widget that inherits `filters`, `selected`, and
/// `onChanged` from `AppFiltersStl`.
class AppFilters extends AppFiltersStl {
  const AppFilters({
    super.key,
    required super.filters,
    required super.selected,
    required super.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final filter in filters)
          FilterChip(
            label: Text(filter),
            selected: selected == filter,
            onSelected: (_) => onChanged(filter),
          ),
      ],
    );
  }
}

void main() => runApp(const ExampleApp());

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'ahmnouira_stl example', home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _selected = 'All';
  bool _loading = false;

  void _save() {
    setState(() => _loading = true);
    Future<void>.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      setState(() => _loading = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Saved!')));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const AppTitle(title: 'ahmnouira_stl')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const AppText(
            text:
                'This screen is built from concrete widgets that extend the '
                'ahmnouira_stl prop contracts.',
          ),
          const SizedBox(height: 16),
          AppButton(text: 'Save', loading: _loading, onTap: _save),
          const SizedBox(height: 24),
          AppFilters(
            filters: const ['All', 'Active', 'Done'],
            selected: _selected,
            onChanged: (filter) => setState(() => _selected = filter),
          ),
          const SizedBox(height: 24),
          AppPasswordField(onChange: (_) {}),
        ],
      ),
    );
  }
}
