/// Dart port of `packages/type/fontWeight.ts`.
library;

import 'package:flutter/widgets.dart';

const FontWeight light = FontWeight.w300;
const FontWeight regular = FontWeight.w400;
const FontWeight semibold = FontWeight.w600;

const Map<String, FontWeight> fontWeights = {
  'light': light,
  'regular': regular,
  'semibold': semibold,
};

FontWeight fontWeight(String weight) {
  final value = fontWeights[weight];
  if (value == null) {
    throw ArgumentError('Unable to find font weight: `$weight`. Expected one of: ${fontWeights.keys.join(', ')}');
  }
  return value;
}
