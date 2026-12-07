/// Dart port of `packages/type/styles.ts`.
library;

import 'package:flutter/widgets.dart';
import 'font_family.dart';
import 'font_weight.dart';
import 'scale.dart';

TextStyle _s(double size, {FontWeight? weight, required double lineHeight, double? letterSpacing, String? fontFamily}) {
  return TextStyle(
    fontSize: size,
    fontWeight: weight,
    height: lineHeight, // multiplier
    letterSpacing: letterSpacing,
    fontFamily: fontFamily,
  );
}

final TextStyle caption01 = _s(scale01, weight: regular, lineHeight: 1.33333, letterSpacing: 0.32);
final TextStyle caption02 = _s(scale02, weight: regular, lineHeight: 1.28572, letterSpacing: 0.32);
final TextStyle label01 = _s(scale01, weight: regular, lineHeight: 1.33333, letterSpacing: 0.32);
final TextStyle label02 = _s(scale02, weight: regular, lineHeight: 1.28572, letterSpacing: 0.16);
final TextStyle helperText01 = _s(scale01, lineHeight: 1.33333, letterSpacing: 0.32);
final TextStyle helperText02 = _s(scale02, lineHeight: 1.28572, letterSpacing: 0.16);
final TextStyle bodyShort01 = _s(scale02, weight: regular, lineHeight: 1.28572, letterSpacing: 0.16);
final TextStyle bodyLong01 = _s(scale02, weight: regular, lineHeight: 1.42857, letterSpacing: 0.16);
final TextStyle bodyShort02 = _s(scale03, weight: regular, lineHeight: 1.375, letterSpacing: 0);
final TextStyle bodyLong02 = _s(scale03, weight: regular, lineHeight: 1.5, letterSpacing: 0);
final TextStyle code01 = _s(scale01, weight: regular, lineHeight: 1.33333, letterSpacing: 0.32, fontFamily: mono);
final TextStyle code02 = _s(scale02, weight: regular, lineHeight: 1.42857, letterSpacing: 0.32, fontFamily: mono);
final TextStyle heading01 = _s(scale02, weight: semibold, lineHeight: 1.42857, letterSpacing: 0.16);
final TextStyle productiveHeading01 = _s(scale02, weight: semibold, lineHeight: 1.28572, letterSpacing: 0.16);
final TextStyle heading02 = _s(scale03, weight: semibold, lineHeight: 1.5, letterSpacing: 0);
final TextStyle productiveHeading02 = _s(scale03, weight: semibold, lineHeight: 1.375, letterSpacing: 0);
final TextStyle productiveHeading03 = _s(scale05, weight: regular, lineHeight: 1.4, letterSpacing: 0);
final TextStyle productiveHeading04 = _s(scale07, weight: regular, lineHeight: 1.28572, letterSpacing: 0);
final TextStyle productiveHeading05 = _s(scale08, weight: regular, lineHeight: 1.25, letterSpacing: 0);
final TextStyle productiveHeading06 = _s(scale10, weight: light, lineHeight: 1.199, letterSpacing: 0);
final TextStyle productiveHeading07 = _s(scale12, weight: light, lineHeight: 1.199, letterSpacing: 0);
final TextStyle expressiveHeading01 = _s(scale02, weight: semibold, lineHeight: 1.25, letterSpacing: 0.16);
final TextStyle expressiveHeading02 = _s(scale03, weight: semibold, lineHeight: 1.5, letterSpacing: 0);
final TextStyle expressiveHeading03 = _s(scale05, weight: regular, lineHeight: 1.4, letterSpacing: 0);
final TextStyle expressiveHeading04 = _s(scale07, weight: regular, lineHeight: 1.28572, letterSpacing: 0);
final TextStyle expressiveHeading05 = _s(scale08, weight: regular, lineHeight: 1.25, letterSpacing: 0);
final TextStyle expressiveHeading06 = _s(scale08, weight: semibold, lineHeight: 1.25, letterSpacing: 0);
final TextStyle expressiveParagraph01 = _s(scale06, weight: light, lineHeight: 1.334, letterSpacing: 0);
final TextStyle quotation01 = _s(scale05, weight: regular, lineHeight: 1.3, letterSpacing: 0, fontFamily: serif);
final TextStyle quotation02 = _s(scale08, weight: light, lineHeight: 1.25, letterSpacing: 0, fontFamily: serif);
final TextStyle display01 = _s(scale10, weight: light, lineHeight: 1.19, letterSpacing: 0);
final TextStyle display02 = _s(scale10, weight: semibold, lineHeight: 1.19, letterSpacing: 0);
final TextStyle display03 = _s(scale10, weight: light, lineHeight: 1.19, letterSpacing: 0);
final TextStyle display04 = _s(scale10, weight: semibold, lineHeight: 1.19, letterSpacing: 0);

// v11 tokens
final TextStyle legal01 = _s(scale01, weight: regular, lineHeight: 1.33333, letterSpacing: 0.32);
final TextStyle legal02 = _s(scale02, weight: regular, lineHeight: 1.28572, letterSpacing: 0.16);
final TextStyle bodyCompact01 = bodyShort01;
final TextStyle bodyCompact02 = bodyShort02;
final TextStyle body01 = bodyLong01;
final TextStyle body02 = bodyLong02;
final TextStyle headingCompact01 = productiveHeading01;
final TextStyle headingCompact02 = productiveHeading02;
final TextStyle heading03 = productiveHeading03;
final TextStyle heading04 = productiveHeading04;
final TextStyle heading05 = productiveHeading05;
final TextStyle heading06 = productiveHeading06;
final TextStyle heading07 = productiveHeading07;
final TextStyle fluidHeading03 = expressiveHeading03;
final TextStyle fluidHeading04 = expressiveHeading04;
final TextStyle fluidHeading05 = expressiveHeading05;
final TextStyle fluidHeading06 = expressiveHeading06;
final TextStyle fluidParagraph01 = expressiveParagraph01;
final TextStyle fluidQuotation01 = quotation01;
final TextStyle fluidQuotation02 = quotation02;
final TextStyle fluidDisplay01 = display01;
final TextStyle fluidDisplay02 = display02;
final TextStyle fluidDisplay03 = display03;
final TextStyle fluidDisplay04 = display04;
