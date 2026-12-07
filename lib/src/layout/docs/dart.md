# `@carbon/layout` (Dart)

Dart port of Carbon layout tokens/utilities.

## Convert

```dart
import 'package:carbon_design_system/src/layout/index.dart' as layout;

layout.baseFontSize; // 16
layout.rem(16); // 16.0 (px value represented as logical px/rem-scaled number)
layout.em(16);  // 16.0
```

## Breakpoints

```dart
final md = breakpoints[BreakpointName.md];
final up = breakpointUp(BreakpointName.lg);
```

## Tokens

```dart
spacing05; // 16.0
fluidSpacing02; // 2.0 (vw units represented as numeric token)
container03; // 48.0
sizeMd; // 40.0
borderRadius04; // 4.0
```

## Mini unit

```dart
miniUnits(2); // 16.0
```
