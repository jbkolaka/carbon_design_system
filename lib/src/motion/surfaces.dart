/// Dart/Flutter port of `packages/motion/surfaces.ts`.
library;

import 'tokens.dart';

class MotionEasingSpec {
  const MotionEasingSpec({required this.name, required this.mode});
  final EasingName name;
  final EasingMode mode;
}

class MotionSurfaceBase {
  const MotionSurfaceBase({
    required this.duration,
    required this.enterEasing,
    required this.exitEasing,
  });

  final DurationName duration;
  final MotionEasingSpec enterEasing;
  final MotionEasingSpec exitEasing;
}

class RevealSurface extends MotionSurfaceBase {
  const RevealSurface({
    required super.duration,
    required super.enterEasing,
    required super.exitEasing,
    required this.enter,
    required this.exit,
  });

  final String kind = 'reveal';
  final Map<String, Object?> enter;
  final Map<String, Object?> exit;
}

class SharedElementSurface extends MotionSurfaceBase {
  const SharedElementSurface({
    required super.duration,
    required super.enterEasing,
    required super.exitEasing,
    this.enter,
    this.exit,
    this.origin,
  });

  final String kind = 'shared-element';
  final Map<String, Object?>? enter;
  final Map<String, Object?>? exit;
  final String? origin; // 'trigger'
}

typedef MotionSurfaceDefinition = MotionSurfaceBase;

const Map<String, MotionSurfaceDefinition> surfaces = {
  'disclosure': RevealSurface(
    duration: DurationName.moderate01,
    enter: {'blockSize': 'auto', 'opacity': 1},
    exit: {'blockSize': 0, 'opacity': 0},
    enterEasing: MotionEasingSpec(name: EasingName.entrance, mode: EasingMode.productive),
    exitEasing: MotionEasingSpec(name: EasingName.exit, mode: EasingMode.productive),
  ),
  'contextual': RevealSurface(
    duration: DurationName.fast02,
    enter: {'opacity': 1, 'transform': 'scale(1)'},
    exit: {'opacity': 0, 'transform': 'scale(0.96)'},
    enterEasing: MotionEasingSpec(name: EasingName.entrance, mode: EasingMode.expressive),
    exitEasing: MotionEasingSpec(name: EasingName.exit, mode: EasingMode.expressive),
  ),
  'expand': SharedElementSurface(
    duration: DurationName.moderate02,
    enter: {'opacity': 1, 'transform': 'scale(1)'},
    exit: {'opacity': 0, 'transform': 'scale(0.96)'},
    enterEasing: MotionEasingSpec(name: EasingName.standard, mode: EasingMode.productive),
    exitEasing: MotionEasingSpec(name: EasingName.standard, mode: EasingMode.productive),
  ),
  'invoke': SharedElementSurface(
    duration: DurationName.moderate02,
    origin: 'trigger',
    enterEasing: MotionEasingSpec(name: EasingName.standard, mode: EasingMode.expressive),
    exitEasing: MotionEasingSpec(name: EasingName.standard, mode: EasingMode.expressive),
  ),
};

String describeSurface(Object surface) => surface is String ? '`$surface` surface' : 'custom surface';

MotionSurfaceDefinition defineMotionSurface(MotionSurfaceDefinition definition) {
  // Validate token references eagerly.
  resolveDuration(definition.duration);
  resolveEasing(definition.enterEasing.name, definition.enterEasing.mode);
  resolveEasing(definition.exitEasing.name, definition.exitEasing.mode);
  if (definition is RevealSurface) {
    if (definition.enter.isEmpty || definition.exit.isEmpty) {
      throw ArgumentError('Reveal surface must define non-empty enter/exit keyframes.');
    }
  }
  return definition;
}

MotionSurfaceDefinition getMotionSurface(Object surface) {
  if (surface is MotionSurfaceDefinition) return defineMotionSurface(surface);
  if (surface is String) {
    final def = surfaces[surface];
    if (def == null) {
      throw ArgumentError(
        'Unable to find surface `$surface`. Expected one of: ${surfaces.keys.join(', ')}',
      );
    }
    return def;
  }
  throw ArgumentError('Surface must be a built-in name or a MotionSurfaceDefinition.');
}
