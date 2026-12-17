# lib/data/repositories

Repositories: the source of truth for application data.

Contains `database_schema_repository.dart`: `DatabaseSchemaRepository`,
which provides the schema domain models (tree nodes) to the UI layer.

Like all repositories, it is provided via `package:provider` and
injected into the view model that needs it.
