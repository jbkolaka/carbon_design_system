| Property       | Value                      |
|----------------|----------------------------|
| type           | ai-agent-guide             |
| framework      | Carbon-Flutter             |
| language       | Dart                       |
| ui-framework   | Flutter / Material 3       |
| platforms      | Android, iOS               |
| min-sdk        | Android API 21 / iOS 13    |

# Carbon Design System Flutter - AI Agent Guide

Carbon Design System for Flutter is a multi-package workspace providing IBM Carbon v11 raw tokens, themes, semantic/component token interfaces and Flutter components.

The demo application is `carbon_flutter_demo`, also called **Design System Toolbox**.

- Dart 3.9+
- Flutter 3.35+
- Android API 21+
- iOS 13+

## Skills

Load skills on demand for detailed guidance:

- **`carbon-flutter-vocabulary`** - Carbon terms, packages and core concepts.
- **`carbon-flutter-framework-usage`** - themes, tokens, imports, components, localization and testing.
- **`carbon-flutter-figma-to-dart`** - map Figma/Carbon token families to raw, semantic or component Dart layers.
- **`carbon-flutter-migration-guide`** - migrate native, Material or custom components to Carbon.
- **`carbon-flutter-accessibility`** - Semantics, screen readers, text scale, high contrast and orientation.
- **`flutter-mvvm-structure`** - scaffold or restructure a Flutter package into the industry-standard MVVM folder structure.

## Key files

| File | Purpose |
|------|---------|
| `pubspec.yaml` | Workspace manifest |
| `README.md` | Package overview and workspace commands |
| `carbon_core/lib/components/` | Carbon widgets, prefixed with `Carbon` |
| `carbon_theme_contract/lib/` | Abstract theme contract and generated token interfaces |
| `carbon_global_raw_tokens/lib/` | Generated Carbon raw tokens |
| `carbon_theme_white/lib/` | White theme |
| `carbon_theme_g10/lib/` | Gray 10 theme |
| `carbon_theme_g90/lib/` | Gray 90 theme |
| `carbon_theme_g100/lib/` | Gray 100 theme |
| `app/lib/` | Demo application |
| `MIGRATION.md` | Public API migration and breaking-change guide |

## Critical rules

- Load `carbon-flutter-vocabulary` before discussing Carbon tokens or themes.
- Load `carbon-flutter-framework-usage` before writing or reviewing code that uses Carbon components or tokens.
- Load `carbon-flutter-figma-to-dart` when mapping a Figma or design token name to its Dart equivalent.
- Load `carbon-flutter-migration-guide` when adopting Carbon or replacing native/custom components.
- Load `carbon-flutter-accessibility` when implementing Semantics, screen-reader behavior, text scale or high contrast.
- Never create or edit files in `carbon_global_raw_tokens`, `carbon_theme_contract`, `carbon_theme_white`, `carbon_theme_g10`, `carbon_theme_g90` or `carbon_theme_g100`; these token and theme implementations are generated.
- Never create a root barrel file for `carbon_core`. Import component files directly, for example `package:carbon_core/components/button/carbon_button.dart`.
- Use `CarbonTheme.of(context)` for Carbon colors, spacing, typography and component tokens.
- Use `CarbonLocalizations.of(context)` for library-owned labels and accessibility strings.
- Use `CarbonThemeConfigModel` only for supported component-specific tuning.
- Prefix public Carbon widgets with `Carbon`, for example `CarbonButton` and `CarbonTag`.
- Wrap every new interactive widget in an appropriate `Semantics` node.
- When introducing a breaking change or deprecation, update both `MIGRATION.md` and `skills/carbon-flutter-migration-guide/SKILL.md`.

## Before committing

1. Run `dart format .`.
2. Run `flutter analyze --no-pub`.
3. Fix all analyzer errors.
4. Run `flutter test` in every modified package.
5. For app, theme or component changes, verify White, Gray 10, Gray 90 and Gray 100 themes.
