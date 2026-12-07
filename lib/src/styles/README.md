# Carbon Styles (Dart/Flutter port)

Dart/Flutter port of Carbon's `@carbon/styles` package.

This mirrors the original package structure (`scss/` modules and key entrypoints)
as Dart modules that expose Carbon style tokens/utilities for Flutter widgets.
It is not a Sass compiler; it provides the same conceptual structure and values
(colors, spacing, motion, theme tokens, type scale, layout helpers) in Dart.

## Structure

- `index.dart` — package entrypoint (mirrors `index.scss`)
- `scss/config.dart` — config (`$prefix`, feature switches conceptually)
- `scss/colors.dart` — color palette exports
- `scss/spacing.dart` — spacing tokens
- `scss/border_radius.dart` — border radius tokens
- `scss/motion.dart` — motion tokens/curves
- `scss/type.dart` — type tokens
- `scss/themes.dart` / `scss/theme.dart` — theme maps and token access
- `scss/layer.dart` / `scss/layout.dart` / `scss/breakpoint.dart` / `scss/grid.dart`
- `scss/utilities/` — focus/convert/z-index/etc helpers
- `scss/components/` — component style token/index stubs (structure parity)

The Flutter runtime theme used by widgets remains `lib/src/themes/` (`AppTheme` / `AppThemeTokens`).
This package provides the Carbon-styles-shaped Dart source.
