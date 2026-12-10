---
name: carbon-flutter-framework-usage
description: Full Carbon Flutter usage reference for workspace imports, themes, tokens, localization, components, Semantics and testing
license: Apache-2.0
---

# Carbon Flutter Framework Usage

Use this skill before writing or reviewing Dart code that uses Carbon components or tokens.

## 1. Workspace structure

- `carbon_core/lib/components/`: Carbon UI components
- `carbon_core/lib/l10n/gen/`: `CarbonLocalizations`
- `carbon_theme_contract/lib/`: abstract theme contract and token interfaces
- `carbon_global_raw_tokens/lib/`: generated primitive token values
- `carbon_theme_white`, `carbon_theme_g10`, `carbon_theme_g90`, `carbon_theme_g100`: concrete themes
- `carbon_accessibility_plugin`: native high-contrast integration
- `app/lib/`: demo application

## 2. Import components directly

Do not create a root barrel for `carbon_core`. Import the implementation file needed:

```dart
import 'package:carbon_core/components/button/carbon_button.dart';
import 'package:carbon_core/components/form_input/carbon_text_input.dart';
import 'package:carbon_core/components/tag/carbon_tag.dart';
```

Prefix Carbon widgets with `Carbon`, for example `CarbonButton`, `CarbonTag`, `CarbonTextInput` and `CarbonModal`.

## 3. Theme setup

Wrap the application or a subtree with `CarbonTheme` and provide `ThemeMode`:

```dart
CarbonTheme(
  themeContract: currentTheme,
  themeMode: ThemeMode.light,
  onColoredSurface: false,
  child: MaterialApp(
    theme: currentTheme.themeData,
    darkTheme: currentTheme.darkThemeData,
    home: MyApp(),
  ),
)
```

Resolve the active contract from context:

```dart
final theme = CarbonTheme.of(context);
final isDark = CarbonTheme.isCarbonInDarkTheme(context);
```

Concrete theme implementations:

```dart
import 'package:carbon_theme_white/white_theme.dart';
import 'package:carbon_theme_g10/g10_theme.dart';
import 'package:carbon_theme_g90/g90_theme.dart';
import 'package:carbon_theme_g100/g100_theme.dart';
```

Use `CarbonThemeTweak` for a localized light/dark override:

```dart
CarbonThemeTweak(
  tweak: CarbonThemeTweakType.forceDark,
  child: Preview(),
)
```

Use `CarbonThemeConfigModel` only for supported component tuning:

```dart
CarbonThemeConfigModel(
  button: CarbonButtonConfig(rounded: true),
  textInput: CarbonTextInputConfig(rounded: true),
  child: child,
)
```

## 4. Tokens

Resolve design values through the active theme. Never hardcode equivalent spacing, colors or typography in Carbon UI code.

```dart
final theme = CarbonTheme.of(context);

final color = theme.colorScheme(context).backgroundPrimary;
final space = theme.spaceScheme(context).paddingInline16;
final size = theme.sizeScheme(context);
final typography = theme.typographyTokens;
final component = theme.componentsTokens(context).button;
```

The contract exposes these main accessors:

- `colorScheme(context)`
- `spaceScheme(context)`
- `sizeScheme(context)`
- `gridScheme(context)`
- `componentsTokens(context)`
- `providersTokens(context)`
- `typographyTokens`
- `borderTokens`
- `elevationTokens`
- `opacityTokens`
- `fontTokens`

Do not manually edit generated raw or theme token files. Generated locations include:

- `carbon_global_raw_tokens`
- `carbon_theme_contract`
- `carbon_theme_white`
- `carbon_theme_g10`
- `carbon_theme_g90`
- `carbon_theme_g100`

If a component lacks a dedicated token, reuse an existing semantic or provider token rather than inventing a generated API.

## 5. Localization and accessibility strings

Register `CarbonLocalizations.delegate` and use it instead of hardcoded Carbon labels or accessibility strings:

```dart
supportedLocales: CarbonLocalizations.supportedLocales,
localizationsDelegates: [
  CarbonLocalizations.delegate,
],
```

```dart
final l10n = CarbonLocalizations.of(context);
Semantics(
  label: l10n?.core_common_loading_a11y,
  child: const CarbonLoading(),
)
```

Every interactive widget must expose an appropriate `Semantics` root. Set `button`, `checked`, `toggled`, `enabled`, `selected`, `label`, `hint` or `value` according to the control. Exclude decorative children from the semantics tree when a meaningful parent label is present.

## 6. Component conventions

- Preserve state and disabled behavior; do not replace a Carbon control with a native control solely for styling.
- Keep event callbacks and controllers on the public component API.
- Reuse Carbon enums and internal state types from the component package.
- Add keys only when testing or framework behavior requires them.
- Do not duplicate `Theme.of(context)` styling where a Carbon token or component modifier is available.
- Wrap state changes with stable, platform-appropriate semantics.

## 7. Testing

Prefer package-local widget tests and token tests.

```sh
flutter pub get
flutter analyze
cd carbon_core && flutter test
```

Run tests in every package changed. For the full workspace, run the package commands listed in `README.md`.

## 8. Before a commit

- Format all changed Dart files.
- Run `flutter analyze --no-pub` in the workspace or modified package.
- Fix analyzer errors.
- Run `flutter test` in every modified package.
- Verify light and dark themes and text scaling for changed UI.
