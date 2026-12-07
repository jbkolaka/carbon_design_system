# Carbon Type (Dart/Flutter)

Dart/Flutter port of Carbon's `@carbon/type` package.

Type tokens and helpers are grouped here, with `index.dart` as the module barrel.

## Structure

- `index.dart` — public exports
- `scale.dart` — type scale
- `font_family.dart` — IBM Plex font family stacks
- `font_weight.dart` — font weights
- `styles.dart` — Carbon type tokens as `TextStyle` values
- `tokens.dart` — token names
- `reset.dart` — reset/base styles
- `fluid.dart` — fluid type helpers (simplified)

## Usage

```dart
import 'package:carbon_design_system/src/type/index.dart' as type;

final style = type.bodyCompact01;
final h = type.heading03;
```
