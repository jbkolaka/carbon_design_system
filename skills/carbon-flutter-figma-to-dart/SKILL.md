---
name: carbon-flutter-figma-to-dart
description: Reference for deriving Dart naming and token package placement from Figma/Carbon token families
license: Apache-2.0
---

# Carbon Flutter Figma-to-Dart Mapping

Use this skill when translating Figma or Carbon token names into this repository's Dart/package structure.

## Token layers

| Layer | Location | Purpose |
|-------|----------|---------|
| Raw | `carbon_global_raw_tokens/lib/` | Primitive values |
| Semantic | `carbon_theme_contract/lib/theme/tokens/semantic/` | Meaningful color, border, effect, elevation, font, grid, opacity, size and space groups |
| Component | `carbon_theme_contract/lib/theme/tokens/components/` | Component-specific values |
| Material | `carbon_theme_contract/lib/theme/tokens/material/` | Material color bridges |
| Theme implementation | `carbon_theme_white`, `carbon_theme_g10`, `carbon_theme_g90`, `carbon_theme_g100` | Concrete Carbon theme values |

## Lookup workflow

1. Decide whether the design value is primitive, semantic or component-scoped.
2. Search `carbon_theme_contract/lib/theme/tokens/` for the corresponding interface.
3. Search the concrete theme package for implementation details.
4. Consume the value through `CarbonTheme.of(context)` accessors.
5. Do not edit generated token files or invent a missing token manually.

## Raw tokens

Raw token families live under `carbon_global_raw_tokens/lib/`.

Examples of likely families:

- border
- color
- dimension
- effect
- elevation
- font
- grid
- opacity

Import raw tokens only in theme implementation or token-generation code, not from normal component widgets.

## Semantic tokens

Semantic interface files live in `carbon_theme_contract/lib/theme/tokens/semantic/`.

Access semantic values through contract schemes:

```dart
final theme = CarbonTheme.of(context);

theme.colorScheme(context);
theme.spaceScheme(context);
theme.sizeScheme(context);
theme.gridScheme(context);
theme.borderTokens;
theme.elevationTokens;
theme.opacityTokens;
theme.fontTokens;
```

Common semantic file names include:

- `carbon_color_action_semantic_tokens.dart`
- `carbon_color_bg_semantic_tokens.dart`
- `carbon_color_border_semantic_tokens.dart`
- `carbon_color_content_semantic_tokens.dart`
- `carbon_color_surface_semantic_tokens.dart`
- `carbon_space_semantic_tokens.dart`
- `carbon_size_semantic_tokens.dart`
- `carbon_typography_tokens.dart`

## Component tokens

Component token interfaces live in `carbon_theme_contract/lib/theme/tokens/components/`.

Typical access pattern:

```dart
final button = CarbonTheme.of(context)
    .componentsTokens(context)
    .button;
```

The generated component group is named with lower camel-case accessors. File names follow component domains, for example:

- `carbon_button_tokens.dart`
- `carbon_textInput_tokens.dart`
- `carbon_pinCodeInput_tokens.dart`
- `carbon_progressBar_tokens.dart`
- `carbon_stepProgressIndicator_tokens.dart`
- `carbon_uiShell_tokens.dart`

Do not convert every Figma hierarchy segment literally if the repository already exposes a flattened generated property. Search the Dart interface and concrete implementation for the authoritative name.

## Naming rules

- Repository package prefixes use `carbon_`.
- Public widgets use `Carbon` + PascalCase, such as `CarbonButton`.
- Component files use `carbon_<component>.dart`.
- Component token files use `carbon_<component>_tokens.dart`.
- Semantic files use `carbon_<family>_semantic_tokens.dart`.
- Accessors flatten hierarchy into lower camel-case names.

## Practical examples

| Need | Preferred lookup |
|------|------------------|
| Semantic background color | `CarbonTheme.of(context).colorScheme(context)` or the appropriate color token group |
| Responsive spacing | `CarbonTheme.of(context).spaceScheme(context)` |
| Component spacing | `CarbonTheme.of(context).componentsTokens(context).<component>` |
| Typography | `CarbonTheme.of(context).typographyTokens` |
| Raw primitive | `carbon_global_raw_tokens/lib/<family>_raw_tokens.dart` |

## Critical stop conditions

Stop and do not guess if:

- The task asks to create or edit generated token files.
- The Figma name exists only in Figma and has no interface or theme implementation mapping.
- A component-specific token is missing and a semantic/provider token is not clearly equivalent.
