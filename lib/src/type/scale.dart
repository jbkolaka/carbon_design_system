/// Dart port of `packages/type/scale.ts`.
library;

double getTypeSize(int step) {
  if (step <= 1) return 12;
  return getTypeSize(step - 1) + (((step - 2) ~/ 4) + 1) * 2;
}

const double scale01 = 12;
const double scale02 = 14;
const double scale03 = 16;
const double scale04 = 18;
const double scale05 = 20;
const double scale06 = 24;
const double scale07 = 28;
const double scale08 = 32;
const double scale09 = 36;
const double scale10 = 42;
const double scale11 = 48;
const double scale12 = 54;
const double scale13 = 60;
const double scale14 = 68;
const double scale15 = 76;
const double scale16 = 84;
const double scale17 = 92;
const double scale18 = 102;
const double scale19 = 112;
const double scale20 = 122;
const double scale21 = 132;
const double scale22 = 144;
const double scale23 = 156;

const List<double> scale = [
  scale01, scale02, scale03, scale04, scale05, scale06, scale07, scale08, scale09,
  scale10, scale11, scale12, scale13, scale14, scale15, scale16, scale17, scale18,
  scale19, scale20, scale21, scale22, scale23,
];
