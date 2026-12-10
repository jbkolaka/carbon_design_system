---
name: carbon-flutter-vocabulary
description: Reference guide for Carbon Design System Flutter vocabulary and core concepts (tokens, themes, theme contracts, component tokens and providers)
license: Apache-2.0
---

# Carbon Flutter Vocabulary

This skill applies to the Carbon Design System Flutter repository. It defines repository terminology and directs agents to the correct Carbon skill for implementation tasks.

## Terminology

| Term | Definition |
|------|------------|
| **raw token** | Primitive design value stored in `carbon_global_raw_tokens/lib/`, such as colors, dimensions, borders, elevation, fonts, grids or opacity |
| **semantic token** | Reusable token with UI meaning, exposed through `CarbonThemeContract` schemes and token groups |
| **component token** | Token scoped to a Carbon component, returned by `CarbonTheme.of(context).componentsTokens(context)` |
| **theme contract** | `CarbonThemeContract`, implemented by the concrete White, Gray 10, Gray 90 and Gray 100 themes |
| **theme** | Runtime provider `CarbonTheme` that exposes the active `CarbonThemeContract`, theme mode and colored-surface state |
| **theme tweak** | Subtree override from `CarbonThemeTweak` that can invert or force the light/dark appearance |
| **theme config** | Component tuning supplied by `CarbonThemeConfigModel`, such as rounded buttons or text inputs |
| **provider token** | Token grouping exposed through `CarbonProvidersTokens` for shared global values |
| **component** | Reusable Flutter widget in `carbon_core/lib/components/<name>/`, prefixed with `Carbon` |
| **demo app** | The `app/` package, named `carbon_flutter_demo`, that showcases themes, tokens and components |
| **direct package import** | Import convention that imports component files directly instead of creating or using a root barrel |

## Theme packages

| Package | Theme |
|---------|-------|
| `carbon_theme_white` | White - light |
| `carbon_theme_g10` | Gray 10 - light |
| `carbon_theme_g90` | Gray 90 - dark |
| `carbon_theme_g100` | Gray 100 - dark |

## When to load which skill

| Task | Skill |
|------|-------|
| Explain Carbon-specific terms or package roles | `carbon-flutter-vocabulary` |
| Write or review Dart/Flutter code using Carbon components, themes or tokens | `carbon-flutter-framework-usage` |
| Map a Figma or design token family to its Dart/package layer | `carbon-flutter-figma-to-dart` |
| Migrate native, Material or custom components to Carbon APIs | `carbon-flutter-migration-guide` |
| Implement or review Semantics, screen-reader behavior, text scale or contrast | `carbon-flutter-accessibility` |
