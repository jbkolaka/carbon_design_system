/// Dart port of Carbon spacing tokens (`@carbon/layout`).
library;

import 'convert.dart';

const double miniUnit = 8;
double miniUnits(num count) => rem(miniUnit * count) * baseFontSize;

// Fixed spacing scale (px values)
const double spacing01 = 2; // 0.125rem
const double spacing02 = 4; // 0.25rem
const double spacing03 = 8; // 0.5rem
const double spacing04 = 12; // 0.75rem
const double spacing05 = 16; // 1rem
const double spacing06 = 24; // 1.5rem
const double spacing07 = 32; // 2rem
const double spacing08 = 40; // 2.5rem
const double spacing09 = 48; // 3rem
const double spacing10 = 64; // 4rem
const double spacing11 = 80; // 5rem
const double spacing12 = 96; // 6rem
const double spacing13 = 160; // 10rem

const List<double> spacing = [
  spacing01,
  spacing02,
  spacing03,
  spacing04,
  spacing05,
  spacing06,
  spacing07,
  spacing08,
  spacing09,
  spacing10,
  spacing11,
  spacing12,
  spacing13,
];

// Fluid spacing tokens are viewport-relative in CSS (vw). Represented as numbers.
const double fluidSpacing01 = 0;
const double fluidSpacing02 = 2; // 2vw
const double fluidSpacing03 = 5; // 5vw
const double fluidSpacing04 = 10; // 10vw

const List<double> fluidSpacing = [fluidSpacing01, fluidSpacing02, fluidSpacing03, fluidSpacing04];
