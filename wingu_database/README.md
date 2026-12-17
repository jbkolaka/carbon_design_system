# wingu_database

A Flutter demo application that browses a database schema using Carbon Design
System components (tree view, responsive grid, and shell header).

The app supports light/dark theme switching through the Carbon theme
contracts (White and G100).

## Project structure

The Dart code follows the industry-standard MVVM layout:

```
wingu_database/
├── lib/
│   ├── main.dart
│   ├── main_staging.dart
│   ├── main_development.dart
│   ├── ui/
│   │   └── wingu_database_app.dart
│   ├── core/
│   │   └── breakpoint.dart
│   ├── database_schema/
│   │   ├── view_models/
│   │   │   └── database_schema_view_model.dart
│   │   └── widgets/
│   │       └── database_schema_screen.dart
│   ├── domain/
│   │   └── models/
│   │       └── database_schema_nodes.dart
│   ├── data/
│   │   └── repositories/
│   ├── services/
│   ├── model/
│   ├── config/
│   ├── utils/
│   └── routing/
└── test/
    ├── data/
    ├── domain/
    ├── ui/
    ├── utils/
    ├── testing/
    ├── fakes/
    ├── models/
    └── wingu_database_app_test.dart
```

Layer guide:

- `main*.dart` – entry points (`main.dart`, `main_staging.dart`,
  `main_development.dart`).
- `ui/` – app-level widgets (the `WinguDatabaseApp` shell, including the
  shell header with the theme toggle).
- `core/` – shared utilities (breakpoint helper).
- `<feature>/` – feature folders, each with `view_models/` (selection
  state) and `widgets/` (feature UI).
- `domain/models/` – domain data models (the database schema tree nodes).
- `data/repositories/`, `services/`, `model/`, `config/`, `utils/`,
  `routing/` – standard MVVM layers for data access, services, API models,
  configuration, utilities, and routing.
- `test/` mirrors `lib/` (data/, domain/, ui/, utils/, testing/, fakes/,
  models/) for unit and widget tests.

## Architecture (MVVM)

Each feature view has exactly one view model:

- `DatabaseSchemaScreen` (in `lib/database_schema/widgets/`) receives its
  view model as its only input.
- `DatabaseSchemaViewModel` (in `lib/database_schema/view_models/`) extends
  `ChangeNotifier`, exposes immutable UI state via read-only getters
  (`selectedLabel`), and notifies listeners when the state changes
  (`onNodeActivate` → `notifyListeners`).
- The view re-renders with `ListenableBuilder(listenable: viewModel)` when
  the view model notifies.
- User events (tree node activation) are handled by the view model, which
  then updates its state and notifies the view.

## Getting started

```sh
flutter pub get
flutter analyze
flutter test
```

## Using Carbon

Import Carbon components directly (there is no root barrel for
`carbon_core`):

```dart
import 'package:carbon_core/components/treeview/carbon_treeview.dart';
import 'package:carbon_core/components/grid/carbon_grid.dart';
import 'package:carbon_core/components/ui_shell_header/carbon_ui_shell_header.dart';
```

Resolve colors, spacing, and typography through the active Carbon theme:

```dart
final theme = CarbonTheme.of(context);
final colors = theme.colorScheme(context);
final spacing = theme.spaceScheme(context);
```

Register `CarbonLocalizations` for Carbon labels and accessibility strings.
