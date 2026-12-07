# Carbon Layout (Dart/Flutter)

Dart/Flutter port of Carbon's `@carbon/layout` package.

The module groups layout tokens and helpers, with `index.dart` as its barrel and `docs/` for reference material.

## Structure

- `index.dart` — public exports (package entrypoint)
- `tokens.dart` — token name lists / unstable token metadata
- `convert.dart` — `px`/`rem`/`em` helpers (`baseFontSize`)
- `breakpoint.dart` — Carbon breakpoints and helpers
- `spacing.dart` — spacing + fluid spacing + mini-unit tokens
- `size.dart` — container/icon sizes
- `border_radius.dart` — border radius tokens
- `layout_scale.dart` — deprecated layout scale tokens

## Usage

```dart
import 'package:carbon_design_system/src/layout/index.dart' as layout;

final p = layout.spacing05; // 16.0
final r = layout.borderRadius04; // 4.0
final bp = layout.breakpoints['md'];
```

For Flutter widgets in this repo, spacing/radius are also exposed via
`lib/src/shared/styles/variables/spacing.style.dart` and theme tokens.
