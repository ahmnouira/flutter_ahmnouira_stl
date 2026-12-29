# ahmnouira_stl

A collection of **predefined widget-prop contracts** for Flutter.

Instead of defining a widget family's props over and over, each `App*Stl`
abstract class declares the props (constructor parameters) that a family of
widgets needs. When you build a concrete widget, you `extends` the matching
contract and only implement the UI — all the props come for free.

This makes it fast and consistent to create widgets across your app without
repeating boilerplate.

## Features

- Typography: `AppTextStl`, `AppTitleStl`, `AppTextColorStl`,
  `AppUpperTextStl`, `AppLabelStl`.
- Inputs and auth: `AppTextChangeStl`, `AppPasswordFieldStf`,
  `AppAuthFieldsStl`, `AppLoginStl`.
- Buttons and actions: `AppButtonStl`, `AppButtonTextStl`,
  `AppButtonLoadingStl`, `AppButtonSizeStl`, `AppSearchButtonStl`,
  `AppSubmittingStl`, `AppTapStl`, `AppEditStl`, `AppUdStl`, `AppAlertStl`.
- Selection and toggles: `AppSelectStl`, `AppFilterStl`, `AppFiltersStl`,
  `AppDropdownStl`, `AppCheckboxStl`, `AppSwitchStl`, `AppChangeStl`,
  `AppChangeBoolStl`.
- Search: `AppSearchStl`, `AppUsersSearchStl`.
- Avatars: `AppAvatarStl`, `AppAvatarLoadingStl`.
- Navigation: `AppBottomBarStl`, `AppMainTabStl`,
  `AppBottomNavigatorItem`.

## Getting started

Add the dependency to your `pubspec.yaml`:

```yaml
dependencies:
  ahmnouira_stl: ^0.0.3
```

Then run `flutter pub get`.

## Usage

Import the package:

```dart
import 'package:ahmnouira_stl/ahmnouira_stl.dart';
```

Extend a contract and implement only the UI. The props are already defined:

```dart
class MyButton extends AppButtonTextStl {
  const MyButton({super.key, super.onTap, super.text, super.loading});

  @override
  Widget build(BuildContext context) {
    // `text` and `loading` are inherited from the contract.
    return loading
        ? const CircularProgressIndicator()
        : ElevatedButton(onPressed: onTap, child: Text(text));
  }
}
```

```dart
class MyText extends AppTextStl {
  const MyText({super.key, required super.text});

  @override
  Widget build(BuildContext context) {
    // `text` is inherited from the contract.
    return Text(text, style: Theme.of(context).textTheme.bodyMedium);
  }
}
```

Stateful contracts work the same way, but you provide a `State`:

```dart
class MyPasswordField extends AppPasswordFieldStf {
  const MyPasswordField({super.key, required super.onChange});
  @override
  State<AppPasswordFieldStf> createState() => _MyPasswordFieldState();
}
```

## Contributing

Found a bug or want a new contract? Open an issue or submit a pull request on
the [repository](https://github.com/ahmnouira/flutter_ahmnouira_stl).

## License

MIT. See [LICENSE](LICENSE).
