---
name: carbon-flutter-migration-guide
description: Guide for migrating native, Material or custom Flutter components to Carbon Flutter components and themes
license: Apache-2.0
---

# Carbon Flutter Migration Guide

Use this skill when adopting Carbon in an existing app, replacing native or custom widgets, or changing deprecated Carbon APIs.

## Migration workflow

1. Identify the closest Carbon component under `carbon_core/lib/components/`.
2. Replace the custom implementation with the public `Carbon...` widget.
3. Wrap the app or migrated subtree in `CarbonTheme`.
4. Replace literal colors, spacing and typography with theme accessors.
5. Replace hardcoded labels with `CarbonLocalizations`.
6. Preserve callback, controller and validation behavior.
7. Add or update widget Semantics.
8. Test the migrated surface under White, Gray 10, Gray 90 and Gray 100 themes.

## Replace styling with theme accessors

Before:

```dart
Container(
  color: const Color(0xFF0F62FE),
  padding: const EdgeInsets.all(16),
)
```

After:

```dart
final theme = CarbonTheme.of(context);
Container(
  color: theme.colorScheme(context).backgroundPrimary,
  padding: EdgeInsets.all(theme.spaceScheme(context).paddingInline16),
)
```

Use the actual token or scheme property validated in the repository. Do not guess a new token name.

## Replace Material controls

Prefer direct Carbon equivalents:

| Custom/native pattern | Carbon package |
|-----------------------|----------------|
| Elevated/text/outlined button | `CarbonButton` |
| Checkbox | `CarbonCheckbox` or `CarbonCheckboxItem` |
| Radio button | `CarbonRadioButton` or `CarbonRadioButtonItem` |
| Switch | `CarbonSwitch` or `CarbonSwitchItem` |
| Text field | `CarbonTextInput` |
| Tag/chip | `CarbonTag`, `CarbonFilterChip`, `CarbonSuggestionChip` |
| Modal/dialog | `CarbonModal` or Carbon bottom sheet |
| Progress indicator | `CarbonProgressIndicator` or `CarbonProgressBar` |
| Tabs/navigation | `CarbonTabBar` or `CarbonNavigationBar` |

Import public implementation files directly:

```dart
import 'package:carbon_core/components/button/carbon_button.dart';
```

## Theme migration

Before:

```dart
MaterialApp(
  theme: customTheme,
)
```

After:

```dart
CarbonTheme(
  themeContract: currentCarbonTheme,
  themeMode: selectedThemeMode,
  onColoredSurface: false,
  child: MaterialApp(
    theme: currentCarbonTheme.themeData,
    darkTheme: currentCarbonTheme.darkThemeData,
  ),
)
```

Keep `ThemeData` for Material widgets that cannot be migrated yet, but resolve Carbon widgets through `CarbonTheme.of(context)`.

## Localization migration

Register `CarbonLocalizations.delegate` and replace Carbon-owned labels with localized keys:

```dart
CarbonLocalizations.of(context)?.core_common_loading_a11y
```

Use app localization for product copy, and `CarbonLocalizations` for library-owned labels and accessibility text.

## Breaking changes

When introducing a breaking public API or deprecation:

- Update `MIGRATION.md`.
- Update this migration skill.
- Explain the before and after code.
- Document required migration actions.
- Preserve deprecated APIs only if the repository explicitly uses a deprecation policy.

## 1.0.1 motion/token alignment (non-breaking)

- Motion now follows Carbon v11 tokens and reduced-motion settings. Do not add `Duration(milliseconds: ...)` literals or `Curves.*` for Carbon component motion; use `carbon_global_raw_tokens/motion_raw_tokens.dart` (`durationFast01..slow02`, `motion(...)`).
- Respect reduced motion: gate `AnimationController.repeat/forward/reverse` and implicit animation durations with `MediaQuery.disableAnimationsOf(context)` and `View.of(context).platformDispatcher.accessibilityFeatures.reduceMotion`.
- Use Carbon typography/color tokens (`CarbonTheme.of(context)`) instead of hardcoded `FontWeight`/`Color(...)` literals in component code and examples.

## Verification

- Analyze migrated packages.
- Run package tests.
- Verify keyboard/focus behavior on web or desktop if supported.
- Verify TalkBack and VoiceOver semantics on Android and iOS.
- Verify light/dark theme overrides and text scaling.
