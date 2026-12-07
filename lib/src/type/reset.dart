/// Dart port of `packages/type/reset.ts`.
library;

import 'package:flutter/widgets.dart';
import 'font_family.dart';
import 'font_weight.dart';

const double baseFontSize = 16;

final TextStyle resetBody = TextStyle(
  fontFamily: sans,
  fontWeight: regular,
  fontSize: baseFontSize,
);

final TextStyle resetStrong = TextStyle(fontWeight: semibold);
final TextStyle resetCode = TextStyle(fontFamily: mono);
