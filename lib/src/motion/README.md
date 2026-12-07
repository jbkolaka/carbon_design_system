# Carbon Motion (Dart/Flutter)

Dart/Flutter port of Carbon's `@carbon/motion` package.

Motion tokens and surface recipes are grouped here, with `index.dart` as the module barrel and `docs/` for reference material.

## Structure

- `index.dart` — public exports (package entrypoint)
- `tokens.dart` — duration/easing tokens and helpers (`motion`, `resolveEasing`, `resolveDuration`)
- `surfaces.dart` — motion surface recipes (`disclosure`, `contextual`, `expand`, `invoke`)

Docs copied from Carbon for reference:
- `docs/sass.md`
- `docs/surfaces.md`

## Usage

```dart
import 'package:carbon_design_system/src/motion/index.dart' as motion;

final d = motion.durationFast01; // Duration(milliseconds: 70)
final curve = motion.motion(EasingName.standard, EasingMode.productive); // Cubic
final surface = motion.getMotionSurface('contextual');
```

For Flutter widgets you can use `Duration` and `Curve` directly with implicit/explicit animations.
