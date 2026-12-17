# lib/ui

App-level widgets.

Contains `wingu_database_app.dart`: the `WinguDatabaseApp` root widget
(MaterialApp shell, CarbonTheme wrapper, localization delegates, and the
shell header with the light/dark theme toggle).

The app wires dependencies with `package:provider`: a
`MultiProvider` at the top of the widget tree provides
`DatabaseSchemaRepository`, which is then injected into the database
schema view model via `context.read`.
