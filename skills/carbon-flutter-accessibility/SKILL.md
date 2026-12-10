---
name: carbon-flutter-accessibility
description: Carbon Flutter Semantics, screen-reader, text-scale, contrast and native accessibility implementation guide
license: Apache-2.0
---

# Carbon Flutter Accessibility

Use this skill for Semantics, TalkBack, VoiceOver, text scaling, high contrast or orientation behavior.

## Semantics root

Every interactive Carbon widget or wrapper must expose a meaningful semantics root:

```dart
Semantics(
  container: true,
  button: true,
  enabled: enabled,
  label: label,
  hint: hint,
  value: value,
  selected: selected,
  onTap: enabled ? onPressed : null,
  child: child,
)
```

Use the flag that describes the control:

| Control | Semantics |
|---------|-----------|
| Button/link | `button`, `enabled`, `label`, `hint`, `onTap` |
| Checkbox | `checked`, `enabled`, `label`, `onTap` |
| Radio | `checked`, `enabled`, `label`, `onTap` |
| Switch/toggle | `toggled`, `checked` if appropriate, `enabled`, `label`, `onTap` |
| Slider | `enabled`, `value`, `increasedValue`, `decreasedValue` |
| Tab | `selected`, `enabled`, `label`, `onTap` |
| Loading/progress | progress or status semantics plus localized label |

Do not add a semantics label to every visual child when a parent control label already communicates the complete action. Mark decorative icons and images with `excludeFromSemantics: true` unless they convey meaning.

## Labels and localization

Use `CarbonLocalizations.of(context)` for library-owned and accessibility labels:

```dart
final l10n = CarbonLocalizations.of(context);
Semantics(
  label: l10n?.core_common_loading_a11y,
  child: const CarbonLoading(),
)
```

Use app localization for product copy. Do not hardcode localized user-facing text in components.

## Native high contrast

The `carbon_accessibility_plugin` package provides native integration. Preserve its platform behavior and do not duplicate native high-contrast detection in Dart unless the component specifically requires a theme-dependent fallback.

Test Android and iOS separately. Verify:

- TalkBack/VoiceOver announces label, role, state and action.
- Disabled controls are not actionable.
- Loading and progress states are announced once or update predictably.
- Focus does not enter decorative elements.
- Custom icon-only controls have a localized semantics label.

## Text scale and layout

- Use Flexible/Expanded, Wrap or scrolling where long text may grow.
- Keep minimum tap targets and component token sizes.
- Avoid fixed-height containers that truncate text at large text scale.
- Preserve logical reading and traversal order.
- Use `MediaQuery.textScalerOf(context)` behavior from the framework rather than manually clamping text unless the component contract requires it.
- Test portrait and landscape orientation.

## Color and contrast

- Resolve foreground and background from `CarbonTheme.of(context)` and semantic/component token accessors.
- Never use raw hardcoded colors in Carbon components.
- Preserve contrast in light and dark themes.
- Do not use color alone to communicate status; add text, icon or shape semantics.
- Test `CarbonThemeTweakType.forceDark`, `forceLight` and `invert`.

## Verification checklist

1. Run the widget through the screen reader.
2. Turn on large text and verify no overflow or clipped labels.
3. Enable high contrast and verify key controls remain distinguishable.
4. Rotate and verify focus order and layout.
5. Toggle reduced motion and verify animations degrade safely.
6. Run automated widget tests for semantics nodes and control actions.
