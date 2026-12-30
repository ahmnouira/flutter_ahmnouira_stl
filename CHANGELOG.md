## 0.0.6

- Add prop contracts for delete buttons, dialogs, image collections, and sites.
- Standardize widget contracts on the shared `AppStl` base and export the new
  contracts from the public barrel.

## 0.0.5

- Add prop contracts for async actions, autocomplete, child composition, error
  states, subtitles, and taps carrying a value.
- Export the new contracts from the public library barrel.
- Use relative imports between internal library files.

## 0.0.4

- Clarify that the package provides prop contracts, not prebuilt UI widgets.
- Improve the package description and update the README usage guidance.
- Remove the password-field contract from the public API.

## 0.0.3

- Add reusable prop contracts for auth fields, buttons, checkbox/dropdown,
  labels, login, search, submitting state, and text styling.
- Export all contracts through the public library barrel.
- Fix the `AppSubmittingStl` default constructor and use relative imports
  between library files.

## 0.0.2

- Add an example app under `example/` demonstrating how to extend the
  `App*Stl` prop contracts.

## 0.0.1

- Initial release.
- Add a set of predefined `App*Stl` widget-prop contracts:
  - Typography: `AppTextStl`, `AppTitleStl`, `AppTextChangeStl`,
    `AppPasswordFieldStf`.
  - Buttons and actions: `AppButtonStl`, `AppButtonTextStl`, `AppTapStl`,
    `AppEditStl`, `AppUdStl`, `AppAlertStl`.
  - Selection and toggles: `AppSelectStl`, `AppFilterStl`, `AppFiltersStl`,
    `AppSwitchStl`, `AppChangeStl`, `AppChangeBoolStl`.
  - Avatars: `AppAvatarStl`, `AppAvatarLoadingStl`.
  - Navigation: `AppBottomBarStl`, `AppMainTabStl`, `AppBottomNavigatorItem`.
- Expose the public API via `lib/ahmnouira_stl.dart`.
