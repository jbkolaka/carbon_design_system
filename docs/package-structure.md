# Carbon Flutter workspace

The Flutter code is organized as a Dart workspace with four packages:

- `carbon_global_raw_tokens` owns Carbon's existing color, layout, grid, motion,
  and typography values.
- `carbon_theme_white`, `carbon_theme_g10`, `carbon_theme_g90`, and
  `carbon_theme_g100` own their Carbon theme maps. `carbon_theme_contract`
  aggregates the palettes and owns the `CTheme` component and theme APIs.
- `carbon_tokens` and `carbon_theme` are compatibility facades.
- `carbon_core` owns Carbon components, styles, and assets. It depends on
  the theme contract, raw tokens, and accessibility plugin.
- `carbon_accessibility_plugin` reads native high-contrast settings on Android
  and uses Flutter accessibility settings elsewhere.
- `app` contains the example Flutter application and platform projects. It
  consumes the root `carbon_design_system` compatibility package.

The root package preserves existing imports such as
`package:carbon_design_system/carbon_design_system.dart`,
`package:carbon_design_system/components.dart`,
`package:carbon_design_system/theme.dart`, and
`package:carbon_design_system/tokens.dart`.

Keep dependencies flowing from components to themes and tokens; the raw-token
package must not depend on either higher-level package.
