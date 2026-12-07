/// Dart port of `packages/styles/scss/_motion.scss` (+ legacy easings).
library;

import 'package:flutter/animation.dart';
export '../../motion/index.dart' hide unstableTokens;

/// Legacy motion vars preserved by Carbon styles.
const Curve easeIn = Cubic(0.25, 0, 1, 1);
const Curve easeOut = Cubic(0, 0, 0.25, 1);
const Curve standardEasing = Cubic(0.5, 0, 0.1, 1);
const Duration transitionBase = Duration(milliseconds: 250);
const Duration transitionExpansion = Duration(milliseconds: 300);
