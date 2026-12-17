## 1.0.1

### Fixed
- Motion: aligned animated components with Carbon v11 motion tokens (duration/easing) and added reduced-motion handling (`MediaQuery.disableAnimations` / platform reduce-motion) for accordion, AI label, bottom sheet scaffold, breadcrumb item, loading, navigation bar indicator/tab bar, overflow menu (contextual scale+fade), PIN code cursor, progress bar (determinate/indeterminate), search, select, and switch.
- Motion: corrected motion surface patterns where applicable (accordion/AI label disclosure uses entrance productive; overflow menu uses entrance expressive with 0.96→1 scale; progress indicator determinate uses standard productive + moderate-02).
- Motion: replaced non-tokenized progress bar indeterminate cycle literal with token-derived duration.
- Tokens: replaced hardcoded doc-example colors in list item examples with Carbon theme color tokens.
- Typography: replaced ad-hoc font weights/styles with Carbon typography tokens in content switcher, dropdown, menu, tabs, step progress indicator, UI shell/header, tab bar, treeview, and chart labels/tooltips.
- Components: fixed chart tooltip theme resolution (bar/bubble chart) and invalid chart token usage in the bar/bubble chart painters; added the reduced-motion check helper used by the bottom sheet scaffold snap path.

## 1.0.0

* Initial modular release of `carbon_core` providing Carbon Design System Flutter components, localization, and assets.
