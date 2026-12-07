# `@carbon/grid` (Dart)

Dart/Flutter port of Carbon grid.

## Config

```dart
import 'package:carbon_design_system/src/grid/index.dart';

GridConfig.columns; // 16
GridConfig.gutter;  // 32.0
GridConfig.gridBreakpoints; // sm/md/lg/xlg/max
```

Breakpoints (Carbon defaults):

| Name | Width | Columns | Margin |
| --- | ---: | ---: | ---: |
| sm | 320 | 4 | 0 |
| md | 672 | 8 | 16 |
| lg | 1056 | 16 | 16 |
| xlg | 1312 | 16 | 16 |
| max | 1584 | 16 | 24 |

## CSS Grid

```dart
CCssGrid(
  fullWidth: false,
  condensed: false,
  narrow: false,
  children: [
    CColumn(sm: 4, md: 4, lg: 8, child: MyCard()),
    CColumn(sm: 4, md: 4, lg: 8, child: MyCard()),
  ],
)
```

## Flex Grid

```dart
CFlexGrid(
  children: [
    CColumn(span: 8, child: MyCard()),
    CColumn(span: 8, child: MyCard()),
  ],
)
```

## Breakpoints

```dart
final bp = breakpointForWidth(MediaQuery.sizeOf(context).width);
final cols = columnCountForBreakpoint(bp);
```
