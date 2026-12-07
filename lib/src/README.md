# Internal library structure

`lib/src/` contains implementation details. Public APIs are exposed through the
barrels in `lib/` (for example, `carbon_design_system.dart`, `components.dart`,
and `theme.dart`).

## Modules

- `components/` — Flutter components, grouped by component.
- `themes/` — Carbon theme data and Flutter theme integration.
- `styles/` — shared style APIs and the Dart SCSS compatibility layer.
- `grid/`, `layout/`, `motion/`, and `type/` — design-system foundations. Each
  has implementation files at its module root, an `index.dart` barrel, and
  `docs/` for reference material.
- `shared/` — helpers and tokens used across modules.

Keep module implementation at the module root rather than nesting another
`src/` directory. Preserve established public exports when reorganizing internals.
