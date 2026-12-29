import 'package:ahmnouira_stl/ahmnouira_stl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Minimal concrete implementations used to exercise the abstract contracts.
///
/// Because `App*Stl` classes are prop contracts, a concrete widget only has to
/// provide a [build] (or a `State` for stateful contracts) and it inherits all
/// the predefined props.
class _TextWidget extends AppTextStl {
  const _TextWidget({required super.text});
  @override
  Widget build(BuildContext context) => Text(text);
}

class _TitleWidget extends AppTitleStl {
  const _TitleWidget({required super.title});
  @override
  Widget build(BuildContext context) => Text(title);
}

class _ButtonWidget extends AppButtonTextStl {
  const _ButtonWidget({super.onTap});
  @override
  Widget build(BuildContext context) => Text('$text/$loading');
}

class _SwitchWidget extends AppSwitchStl {
  const _SwitchWidget({super.value, super.onChanged});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class _SelectWidget extends AppSelectStl {
  const _SelectWidget({required super.selected, required super.onChanged});
  @override
  Widget build(BuildContext context) => Text(selected);
}

void main() {
  group('base contract', () {
    test('AppStl can be extended', () {
      expect(AppStl, isA<Type>());
    });
  });

  group('AppTextStl', () {
    testWidgets('inherits the text prop', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: _TextWidget(text: 'Hello')),
        ),
      );
      expect(find.text('Hello'), findsOneWidget);
    });
  });

  group('AppTitleStl', () {
    testWidgets('inherits the title prop', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: _TitleWidget(title: 'Home')),
        ),
      );
      expect(find.text('Home'), findsOneWidget);
    });
  });

  group('AppButtonTextStl', () {
    test('predefines text and loading props', () {
      var tapped = false;
      final widget = _ButtonWidget(onTap: () => tapped = true);
      expect(widget.text, '');
      expect(widget.loading, isFalse);
      widget.onTap!();
      expect(tapped, isTrue);
    });
  });

  group('AppSwitchStl', () {
    test('predefines value and onChanged props', () {
      bool? reported;
      final widget = _SwitchWidget(
        value: true,
        onChanged: ({required bool value}) => reported = value,
      );
      expect(widget.value, isTrue);
      widget.onChanged!(value: false);
      expect(reported, isFalse);
    });
  });

  group('AppSelectStl', () {
    test('predefines selected and onChanged props', () {
      String? selected;
      final widget = _SelectWidget(
        selected: 'A',
        onChanged: (s) => selected = s,
      );
      expect(widget.selected, 'A');
      widget.onChanged('B');
      expect(selected, 'B');
    });
  });

  group('AppAvatarStl', () {
    test('predefines avatar and size props', () {
      final widget = _Avatar(size: 48, avatar: 'url');
      expect(widget.avatar, 'url');
      expect(widget.size, 48);
    });
  });

  group('AppPasswordFieldStf', () {
    test('predefines password field props', () {
      const widget = _PasswordField(onChange: _noop);
      expect(widget.showLabel, isTrue);
      expect(widget.placeholder, 'Password');
      expect(widget.label, isNull);
      expect(widget.value, isNull);
    });
  });

  group('AppBottomBarStl', () {
    test('predefines navigation props', () {
      const item = AppBottomNavigatorItem(
        icon: Icon(Icons.home),
        label: 'Home',
      );
      final widget = _BottomBar(
        currentIndex: 0,
        onTap: (i) {},
        items: const [item],
      );
      expect(widget.currentIndex, 0);
      expect(widget.items, hasLength(1));
      expect(widget.items.single.label, 'Home');
    });
  });

  group('AppFiltersStl', () {
    test('predefines filters, selected, and onChanged props', () {
      final widget = _Filters(
        filters: const ['All', 'Active'],
        selected: 'All',
        onChanged: (s) {},
      );
      expect(widget.filters, hasLength(2));
      expect(widget.selected, 'All');
    });
  });
}

void _noop(String _) {}

class _Avatar extends AppAvatarStl {
  const _Avatar({required super.avatar, required super.size});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class _PasswordField extends AppPasswordFieldStf {
  const _PasswordField({required super.onChange});
  @override
  State<AppPasswordFieldStf> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<AppPasswordFieldStf> {
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class _BottomBar extends AppBottomBarStl {
  const _BottomBar({
    required super.currentIndex,
    required super.onTap,
    required super.items,
  });
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class _Filters extends AppFiltersStl {
  const _Filters({
    required super.filters,
    required super.selected,
    required super.onChanged,
  });
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
