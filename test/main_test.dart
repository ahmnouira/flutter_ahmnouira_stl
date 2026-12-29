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

  group('AppAuthFieldsStl', () {
    test('predefines email and password controllers', () {
      final widget = _AuthFields(
        email: TextEditingController(),
        password: TextEditingController(),
      );
      expect(widget.email, isNotNull);
      expect(widget.password, isNotNull);
    });
  });

  group('AppButtonLoadingStl', () {
    test('predefines loading prop', () {
      final widget = _ButtonLoading(loading: true);
      expect(widget.loading, isTrue);
    });
  });

  group('AppCheckboxStl', () {
    test('predefines checked and onChanged props', () {
      bool? reported;
      final widget = _Checkbox(
        checked: true,
        onChanged: ({required bool checked}) => reported = checked,
      );
      expect(widget.checked, isTrue);
      widget.onChanged(checked: false);
      expect(reported, isFalse);
    });
  });

  group('AppDropdownStl', () {
    test('predefines dropdown props', () {
      dynamic selected;
      final widget = _Dropdown(user: 'A', onSelect: (v) => selected = v);
      expect(widget.user, 'A');
      expect(widget.smaller, isFalse);
      expect(widget.last, isFalse);
      widget.onSelect!('B');
      expect(selected, 'B');
    });
  });

  group('AppLabelStl', () {
    test('predefines label prop', () {
      const widget = _Label(label: 'Name');
      expect(widget.label, 'Name');
    });
  });

  group('AppLoginStl', () {
    test('predefines login props', () {
      var submitted = false;
      final widget = _Login(
        error: '',
        submitting: false,
        onSubmit: () => submitted = true,
      );
      expect(widget.isLogin, isTrue);
      widget.onSubmit();
      expect(submitted, isTrue);
    });
  });

  group('AppSearchStl', () {
    test('predefines search props', () {
      const widget = _Search();
      expect(widget.page, isTrue);
      expect(widget.fromTop, isFalse);
    });
  });

  group('AppSubmittingStl', () {
    test('predefines submit props via default constructor', () {
      var submitted = false;
      final widget = _Submitting(
        onSubmit: () => submitted = true,
        submitting: true,
      );
      expect(widget.submitting, isTrue);
      widget.onSubmit!();
      expect(submitted, isTrue);
    });
  });

  group('AppTextColorStl', () {
    test('predefines text and color props', () {
      const widget = _TextColor(text: 'Hi', color: Colors.red);
      expect(widget.text, 'Hi');
      expect(widget.color, Colors.red);
    });
  });

  group('AppUpperTextStl', () {
    test('predefines text and upper props', () {
      const widget = _UpperText(text: 'Hi');
      expect(widget.text, 'Hi');
      expect(widget.upper, isTrue);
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

class _AuthFields extends AppAuthFieldsStl {
  const _AuthFields({required super.email, required super.password});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class _ButtonLoading extends AppButtonLoadingStl {
  const _ButtonLoading({required super.loading});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class _Checkbox extends AppCheckboxStl {
  const _Checkbox({required super.checked, required super.onChanged});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class _Dropdown extends AppDropdownStl {
  const _Dropdown({required super.user, super.onSelect});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class _Label extends AppLabelStl {
  const _Label({required super.label});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class _Login extends AppLoginStl {
  const _Login({
    required super.error,
    required super.submitting,
    required super.onSubmit,
  });
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class _Search extends AppSearchStl {
  const _Search();
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class _Submitting extends AppSubmittingStl {
  const _Submitting({super.onSubmit, super.submitting});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class _TextColor extends AppTextColorStl {
  const _TextColor({required super.text, super.color});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class _UpperText extends AppUpperTextStl {
  const _UpperText({required super.text});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
