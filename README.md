# Carbon Design System for Flutter

This repository is a Dart workspace for Carbon's Flutter design system. The
original Carbon tokens, component implementations, and public
`package:carbon_design_system/...` entrypoints are retained.

## Workspace packages

- `carbon_tokens` contains Carbon color, layout, grid, motion, and typography
  tokens.
- `carbon_global_raw_tokens` contains the original Carbon token values.
- `carbon_theme_white`, `carbon_theme_g10`, `carbon_theme_g90`, and
  `carbon_theme_g100` own their Carbon theme maps. `carbon_theme_contract`
  aggregates those maps and contains the theme component and APIs.
- `carbon_accessibility_plugin` provides native high-contrast settings.
- `carbon_theme` and `carbon_tokens` remain compatibility facades.
- `carbon_core` contains Flutter components, styles, and Carbon assets.
- `app` contains the example Flutter application and platform projects.
- The root `carbon_design_system` package is a compatibility facade for the
  existing public imports.

## Development

Fetch workspace dependencies from the repository root:

```sh
flutter pub get
```

Analyze packages and run the example app:

```sh
(cd carbon_tokens && flutter analyze)
(cd carbon_theme && flutter analyze)
(cd carbon_core && flutter analyze)
(cd app && flutter analyze)
(cd app && flutter test)
(cd app && flutter run)
```

Token source APIs are available from `package:carbon_tokens/tokens.dart`,
`package:carbon_tokens/colors.dart`, `package:carbon_tokens/layout.dart`,
`package:carbon_tokens/grid.dart`, `package:carbon_tokens/motion.dart`, and
`package:carbon_tokens/type.dart`.
Existing package consumers can continue importing the root
`carbon_design_system` library.
