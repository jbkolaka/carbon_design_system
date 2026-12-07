/// Dart port of `scss/utilities/_convert.scss`.
library;

const double baseFontSize = 16;
double rem(num px) => px / baseFontSize;
double em(num px) => px / baseFontSize;
