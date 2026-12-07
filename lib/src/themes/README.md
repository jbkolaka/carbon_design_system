# @carbon/themes (Dart port)

This folder is a Dart rewrite of Carbon's `packages/themes` source structure.

Theme token data and helpers are grouped directly in this module, with versioned tokens under `v10/` and token metadata under `tokens/`.

## Structure

- `index.dart` - public exports and theme registry
- `tools.dart` - token name formatting / color adjustment helpers
- `themes.dart` - Carbon v11 theme token maps (white, g10, g90, g100)
- `component_tokens.dart` - component token groups
- `v10/` - v10 token sets (`white`, `g10`, `g90`, `g100`, registry)
- `tokens/` - token metadata/group definitions

## Usage

```dart
import 'package:carbon_design_system/src/themes/index.dart' as themes;

final white = themes.white;
final primary = white['text-primary'];
```

The Carbon theme token data and Flutter runtime theme API are kept together in this module. `AppThemeTokens` adapts the Carbon theme maps for Flutter widgets.
