# lib

Dart sources for the Wingu Database app. The layout follows the
industry-standard MVVM structure:

- `ui/` – app-level widgets (the `WinguDatabaseApp` shell).
- `core/` – shared utilities.
- `database_schema/` – feature folder (with `view_models/` and `widgets/`).
- `domain/` – domain models.
- `data/` – data layer (repositories).
- `services/`, `model/`, `config/`, `utils/`, `routing/` – standard MVVM layers.
