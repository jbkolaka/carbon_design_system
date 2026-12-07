# `@carbon/themes` (Dart)

> Dart documentation for the `lib/src/themes` port of `@carbon/themes`

## Usage

The Dart port mirrors the Carbon themes package structure:

| File | Description |
| --- | --- |
| `package:carbon_design_system/src/themes/index.dart` | Package entrypoint (themes, tokens, helpers) |
| `package:carbon_design_system/src/themes/themes.dart` | v11 theme definitions: `white`, `g10`, `g90`, `g100` |
| `package:carbon_design_system/src/themes/v10/index.dart` | v10 compatibility themes |
| `package:carbon_design_system/src/themes/tokens/index.dart` | Token metadata/types |
| `package:carbon_design_system/src/themes/tools.dart` | Helpers (`formatTokenName`, etc.) |
| `package:carbon_design_system/src/themes/component_tokens.dart` | Component token groups |

Import the entrypoint:

```dart
import 'package:carbon_design_system/src/themes/index.dart' as themes;

void main() {
  final theme = themes.white; // Map<String, String>
  final background = theme['background'];
  final textPrimary = theme['text-primary'];

  print(background);  // #ffffff
  print(textPrimary); // #161616
}
```

Select a theme:

```dart
import 'package:carbon_design_system/src/themes/index.dart' as themes;

final theme = themes.g100; // or themes.white / themes.g10 / themes.g90
final color = theme['link-primary'];
```

Use the theme registry:

```dart
import 'package:carbon_design_system/src/themes/themes.dart';

final theme = themes['g90']!;
```

v10 compatibility tokens:

```dart
import 'package:carbon_design_system/src/themes/index.dart' as themes;

final v10 = themes.whiteV10;
final uiBackground = v10['uiBackground'];
```

## Flutter app integration

For Flutter widgets in this repo, prefer the runtime theme integration:

```dart
import 'package:flutter/material.dart';
import 'package:carbon_design_system/carbon_design_system.dart';

MaterialApp(
  theme: AppTheme.white(),
  darkTheme: AppTheme.gray100(),
  themeMode: ThemeMode.system,
);

// in widgets
final tokens = context.tokens;
Container(color: tokens.background);
```

`lib/src/themes/` contains Carbon token maps and the Flutter `ThemeExtension` (`AppThemeTokens`) consumed by components.
