# Carbon Design System for Flutter

This repository is a Dart workspace structured similarly to `ouds-flutter`, providing Carbon Design System tokens, themes, components, and a demo application.

## Workspace packages

- `carbon_global_raw_tokens`: Global Carbon v11 raw primitive tokens (color, border, dimension, elevation, font, grid, opacity, effect).
- `carbon_theme_contract`: Theme contract (`CarbonThemeContract`), responsive/color/typography schemes, component configurations, and semantic/component token interfaces.
- `carbon_theme_white`: Carbon White (Light) theme implementation.
- `carbon_theme_g10`: Carbon Gray 10 (Light) theme implementation.
- `carbon_theme_g90`: Carbon Gray 90 (Dark) theme implementation.
- `carbon_theme_g100`: Carbon Gray 100 (Dark) theme implementation.
- `carbon_core`: Carbon Flutter UI components, styles, localization, and assets.
- `carbon_accessibility_plugin`: Native high-contrast accessibility integration.
- `app`: Demo Flutter application (`carbon_flutter_demo`) showcasing tokens and components across all four Carbon themes.

## Development

Fetch workspace dependencies from the repository root:

```sh
flutter pub get
```

Analyze packages and run tests:

```sh
flutter analyze
(cd carbon_global_raw_tokens && flutter test)
(cd carbon_theme_contract && flutter test)
(cd carbon_theme_white && flutter test)
(cd carbon_theme_g10 && flutter test)
(cd carbon_theme_g90 && flutter test)
(cd carbon_theme_g100 && flutter test)
(cd carbon_core && flutter test)
(cd carbon_accessibility_plugin && flutter test)
(cd app && flutter test)
```

Run the demo app:

```sh
(cd app && flutter run)
```
