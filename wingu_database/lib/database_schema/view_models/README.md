# lib/database_schema/view_models

View models for the database schema feature.

Contains `database_schema_view_model.dart`: the `DatabaseSchemaViewModel`
(extends `ChangeNotifier`) that holds the selected-label UI state and
handles tree node activation.

The view model receives its repository (`DatabaseSchemaRepository`)
as a constructor argument, injected via `package:provider`.
