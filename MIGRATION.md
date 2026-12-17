# Migration Guide

This guide covers adopting Carbon Design System for Flutter and migrating components or themes to the current Carbon APIs.

## 1.0.1 (component fixes)

No breaking public API changes.

### Motion (Carbon v11)

- Animated Carbon components now use Carbon motion duration/easing tokens from `carbon_global_raw_tokens` and respect reduced-motion (`MediaQuery.disableAnimationsOf` and platform `reduceMotion`) by snapping/using `Duration.zero` or static rendering.
- Disclosure surfaces (accordion, AI label panel) use `moderate-01` + `entrance productive`.
- Contextual overflow menu uses `fast-02` + `entrance expressive` with a 0.96→1 scale transition.
- Determinate progress updates use `standard productive` (tokenized duration); indeterminate loading/progress animations are suppressed under reduced motion.

**Migration action:** if your app relied on previous custom/non-tokenized animation timing or on animations running while reduced-motion is enabled, verify the new behavior. No code changes are required for public component consumers.

### Tokens / typography

- List item doc examples use `CarbonTheme` color tokens instead of hardcoded colors.
- Several components (content switcher, dropdown, menu, tabs, step progress indicator, UI shell/header, tab bar, treeview, charts) now resolve text styles via Carbon typography tokens.
- Chart tooltip builders resolve the Carbon theme correctly (bar/bubble chart); invalid chart token usage was removed in the bar/bubble chart painters.

**Migration action:** none for public API; visual text metrics may align more closely with Carbon type tokens.

## Migrating from native, Material or custom widgets

1. Find the matching public component in `carbon_core/lib/components/`.
2. Import that component directly instead of using a root barrel.
3. Replace native/custom styling with `CarbonTheme.of(context)`.
4. Replace user-facing and accessibility text with app localization or `CarbonLocalizations`.
5. Preserve controllers, validation, callbacks and enabled/disabled state.
6. Wrap interactive controls in `Semantics` with the appropriate role and state.
7. Test the migration in every supported Carbon theme.

### Buttons

Before:

```dart
ElevatedButton(
  onPressed: onPressed,
  child: const Text('Save'),
)
```

After:

```dart
import 'package:carbon_core/components/button/carbon_button.dart';

CarbonButton(
  onPressed: onPressed,
  appearance: CarbonButtonAppearance.brand,
  child: const Text('Save'),
)
```

Use the actual Carbon enum and constructor for the target component. Do not infer new public names.

### Text inputs

Before:

```dart
TextField(
  controller: controller,
  decoration: const InputDecoration(labelText: 'Name'),
)
```

After:

```dart
import 'package:carbon_core/components/form_input/carbon_text_input.dart';

CarbonTextInput(
  controller: controller,
  decoration: const CarbonFormInputDecoration(
    labelText: 'Name',
  ),
)
```

Inspect `carbon_text_input.dart` and `carbon_form_input_decoration.dart` for the current public API before migrating.

## Migrating themes

Wrap the application or migrated subtree in `CarbonTheme`:

```dart
CarbonTheme(
  themeContract: currentTheme,
  themeMode: themeMode,
  onColoredSurface: false,
  child: MaterialApp(
    theme: currentTheme.themeData,
    darkTheme: currentTheme.darkThemeData,
    home: home,
  ),
)
```

The concrete themes are:

- `WhiteTheme` from `carbon_theme_white`
- `G10Theme` from `carbon_theme_g10`
- `G90Theme` from `carbon_theme_g90`
- `G100Theme` from `carbon_theme_g100`

Check each theme package for its current exported implementation and constructor.

## Migrating colors, spacing and typography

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
  padding: EdgeInsets.all(
    theme.spaceScheme(context).paddingInline16,
  ),
)
```

Use properties that exist in the checked repository interfaces. Do not create or guess missing token names.

## Migrating theme configuration

Use `CarbonThemeConfigModel` for supported component tuning:

```dart
CarbonThemeConfigModel(
  button: CarbonButtonConfig(rounded: true),
  textInput: CarbonTextInputConfig(rounded: true),
  child: child,
)
```

Only use configuration types exported by `carbon_theme_contract`.

## Migrating accessibility

- Use `CarbonLocalizations.of(context)` for library-owned labels.
- Set an appropriate Semantics role and state.
- Keep custom icon-only controls accessible with localized labels.
- Support large text, landscape and high contrast.
- Test with TalkBack and VoiceOver.

## Breaking API changes

When changing a public Carbon API:

1. Add a dedicated migration section before other code changes.
2. Show before and after code.
3. Mark removed, deprecated and unchanged behavior clearly.
4. List every required action.
5. Update `skills/carbon-flutter-migration-guide/SKILL.md`.
6. Update package tests and demo usage.

## Verification

Run the smallest relevant package validation:

```sh
dart format .
flutter analyze --no-pub
flutter test
```

Run tests in every modified package. Verify White, Gray 10, Gray 90 and Gray 100 themes plus Android, iOS and text-scaling behavior.
