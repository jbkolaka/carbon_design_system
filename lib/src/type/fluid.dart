/// Dart port of `packages/type/fluid.ts` (simplified for Flutter).
library;

import 'package:flutter/widgets.dart';

/// Flutter doesn't use breakpoint-keyed CSS maps; return the base style.
/// Fluid behavior should be handled by responsive layout/widgets.
TextStyle fluid(TextStyle style) => style;
