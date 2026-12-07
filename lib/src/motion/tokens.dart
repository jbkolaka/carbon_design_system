/// Dart/Flutter port of `packages/motion/tokens.ts`.
library;

import 'package:flutter/animation.dart';

export 'package:flutter/animation.dart' show Cubic, Curve;

enum DurationName { fast01, fast02, moderate01, moderate02, slow01, slow02 }

enum EasingName { standard, entrance, exit }

enum EasingMode { productive, expressive }

typedef CubicBezier = List<double>;

// Durations
const Duration durationFast01 = Duration(milliseconds: 70);
const Duration durationFast02 = Duration(milliseconds: 110);
const Duration durationModerate01 = Duration(milliseconds: 150);
const Duration durationModerate02 = Duration(milliseconds: 240);
const Duration durationSlow01 = Duration(milliseconds: 400);
const Duration durationSlow02 = Duration(milliseconds: 700);

// Aliases (JS exports fast01 etc.)
const Duration fast01 = durationFast01;
const Duration fast02 = durationFast02;
const Duration moderate01 = durationModerate01;
const Duration moderate02 = durationModerate02;
const Duration slow01 = durationSlow01;
const Duration slow02 = durationSlow02;

const Map<DurationName, Duration> durations = {
  DurationName.fast01: durationFast01,
  DurationName.fast02: durationFast02,
  DurationName.moderate01: durationModerate01,
  DurationName.moderate02: durationModerate02,
  DurationName.slow01: durationSlow01,
  DurationName.slow02: durationSlow02,
};

const List<String> unstableTokens = [
  'durationFast01',
  'durationFast02',
  'durationModerate01',
  'durationModerate02',
  'durationSlow01',
  'durationSlow02',
  'easings',
];

// Easing curve numeric definitions.
const Map<EasingName, Map<EasingMode, CubicBezier>> easingCurves = {
  EasingName.standard: {
    EasingMode.productive: [0.2, 0.0, 0.38, 0.9],
    EasingMode.expressive: [0.4, 0.14, 0.3, 1.0],
  },
  EasingName.entrance: {
    EasingMode.productive: [0.0, 0.0, 0.38, 0.9],
    EasingMode.expressive: [0.0, 0.0, 0.3, 1.0],
  },
  EasingName.exit: {
    EasingMode.productive: [0.2, 0.0, 1.0, 0.9],
    EasingMode.expressive: [0.4, 0.14, 1.0, 1.0],
  },
};

// CSS-like string map (parity with JS `easings`).
const Map<String, Map<String, String>> easings = {
  'standard': {
    'productive': 'cubic-bezier(0.2, 0, 0.38, 0.9)',
    'expressive': 'cubic-bezier(0.4, 0.14, 0.3, 1)',
  },
  'entrance': {
    'productive': 'cubic-bezier(0, 0, 0.38, 0.9)',
    'expressive': 'cubic-bezier(0, 0, 0.3, 1)',
  },
  'exit': {
    'productive': 'cubic-bezier(0.2, 0, 1, 0.9)',
    'expressive': 'cubic-bezier(0.4, 0.14, 1, 1)',
  },
};

/// Returns a Flutter [Curve] for the given easing name/mode.
Cubic motion(EasingName name, EasingMode mode) {
  final byName = easingCurves[name];
  if (byName == null) {
    throw ArgumentError(
      'Unable to find easing `$name`. Expected one of: ${easingCurves.keys.join(', ')}',
    );
  }
  final curve = byName[mode];
  if (curve == null) {
    throw ArgumentError(
      'Unable to find mode `$mode` for easing `$name`. Expected one of: ${byName.keys.join(', ')}',
    );
  }
  return Cubic(curve[0], curve[1], curve[2], curve[3]);
}

/// Returns the numeric cubic-bezier values.
List<double> resolveEasing(EasingName name, EasingMode mode) {
  final byName = easingCurves[name];
  if (byName == null) {
    throw ArgumentError(
      'Unable to find easing `$name`. Expected one of: ${easingCurves.keys.join(', ')}',
    );
  }
  final curve = byName[mode];
  if (curve == null) {
    throw ArgumentError(
      'Unable to find mode `$mode` for easing `$name`. Expected one of: ${byName.keys.join(', ')}',
    );
  }
  return List<double>.from(curve);
}

/// Returns the [Duration] for a named surface token duration.
Duration resolveDuration(DurationName name) {
  final duration = durations[name];
  if (duration == null) {
    throw ArgumentError(
      'Unable to find duration `$name`. Expected one of: ${durations.keys.join(', ')}',
    );
  }
  return duration;
}
