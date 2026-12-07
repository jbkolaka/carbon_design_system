# Carbon Grid (Dart/Flutter)

Dart/Flutter port of Carbon's `@carbon/grid` package.

This mirrors the original package structure (`config`, `breakpoint`, `css-grid`,
`flex-grid`, `mixins`) as Dart modules.

## Structure

- `config.dart` — grid configuration (columns, gutter, breakpoints)
- `breakpoint.dart` — breakpoint helpers
- `css_grid.dart` — CSS-grid style layout widgets (`CCssGrid`, `CColumn`, `CGridRow`)
- `flex_grid.dart` — flex-grid style layout widgets (`CFlexGrid`)
- `mixins.dart` — layout helpers
- `index.dart` — public exports

## Usage

```dart
import 'package:carbon_design_system/src/grid/index.dart';

CCssGrid(
  children: [
    CColumn(span: 4, child: Text('A')),
    CColumn(span: 4, child: Text('B')),
    CColumn(span: 8, child: Text('C')),
  ],
)
```

Responsive spans:

```dart
CColumn(
  span: 4,
  md: 8,
  lg: 16,
  child: ...
)
```

See `docs/dart.md` for details.
