---
name: flutter-mvvm-structure
description: Scaffold or restructure a Flutter package's Dart code into the industry-standard MVVM folder structure (lib/main*.dart, ui/, core/, <feature>/{view_models,widgets}, domain/models, data/repositories, services/, model/, config/, utils/, routing/, mirrored test/ folders)
license: Apache-2.0
---

# Flutter MVVM Structure

Use this skill whenever you need to scaffold or restructure a Flutter
package's `lib/` layout into the industry-standard MVVM structure, or
when you need to create the matching `test/` mirror folders.

## Target structure

```
lib/
├── main.dart
├── main_staging.dart
├── main_development.dart
├── ui/
│   └── <app_widget>_app.dart
├── core/
│   └── <shared_utils>.dart
├── <feature_name>/
│   ├── view_models/
│   │   └── <feature_name>_view_model.dart
│   └── widgets/
│       └── <feature_name>_screen.dart
├── domain/
│   └── models/
│       └── <model_name>.dart
├── data/
│   └── repositories/
│       └── <repository_class>.dart
├── services/
├── model/
├── config/
├── utils/
└── routing/

test/
├── data/
├── domain/
├── ui/
├── utils/
├── testing/
└── fakes/
```

## Layer guide

| Folder | Purpose |
|--------|---------|
| `lib/main*.dart` | Entry points (`main.dart`, `main_staging.dart`, `main_development.dart`). |
| `lib/ui/` | App-level widgets (the app shell, e.g. the `MaterialApp` wrapper). |
| `lib/core/` | Shared utilities. |
| `<feature>/` | One folder per feature. |
| `<feature>/view_models/` | View models for the feature. |
| `<feature>/widgets/` | Screens/widgets for the feature. |
| `lib/domain/models/` | Domain models. |
| `lib/data/repositories/` | Repositories (source of truth for application data). |
| `lib/services/`, `lib/model/`, `lib/config/`, `lib/utils/`, `lib/routing/` | Standard MVVM layers for services, API models, configuration, utilities, and routing. |

The `test/` folder mirrors `lib/` (data/, domain/, ui/, utils/, testing/, fakes/, models/) for unit and widget tests.

## File naming conventions

| Artifact | Example |
|-----------|---------|
| Entry point | `main.dart`, `main_staging.dart`, `main_development.dart` |
| App widget | `wingu_database_app.dart` |
| Shared utility | `breakpoint.dart` |
| Feature view model | `database_schema_view_model.dart` |
| Feature screen | `database_schema_screen.dart` |
| Domain model | `database_schema_nodes.dart` |
| Repository | `database_schema_repository.dart` |

## MVVM rules of engagement

- A view is only aware of exactly one view model, and is never aware of
  any other layer or component.
- A view model belongs to exactly one view; it is aware of one or more
  repositories, passed into the view model's constructor.
- A repository can be aware of many services, passed into the
  repository's constructor; a repository can be used by many view models
  but never needs to know them.
- A service is stateless and has no dependencies.
- UI state is immutable; view models extend `ChangeNotifier` and expose
  state via read-only getters.
- The view re-renders with `ListenableBuilder(listenable: viewModel)`.
- Dependency injection: expose services and repositories to the top of
  the widget tree with `package:provider` (`MultiProvider`), then inject
  them via constructor (or `context.read`) into the consuming components.

## When to load this skill

| Task | Skill |
|------|-------|
| Scaffold or restructure a Flutter package's `lib/` into the MVVM structure | `flutter-mvvm-structure` |
