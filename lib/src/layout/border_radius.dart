/// Dart port of Carbon border-radius tokens.
library;

const double borderRadius00 = 0;
const double borderRadius02 = 2;
const double borderRadius04 = 4;
const double borderRadius08 = 8;
const double borderRadius16 = 16;
const double borderRadius24 = 24;
const double borderRadiusMax = 99999;

enum BorderRadiusToken {
  borderRadius00,
  borderRadius02,
  borderRadius04,
  borderRadius08,
  borderRadius16,
  borderRadius24,
  borderRadiusMax,
}

const Map<BorderRadiusToken, double> borderRadius = {
  BorderRadiusToken.borderRadius00: borderRadius00,
  BorderRadiusToken.borderRadius02: borderRadius02,
  BorderRadiusToken.borderRadius04: borderRadius04,
  BorderRadiusToken.borderRadius08: borderRadius08,
  BorderRadiusToken.borderRadius16: borderRadius16,
  BorderRadiusToken.borderRadius24: borderRadius24,
  BorderRadiusToken.borderRadiusMax: borderRadiusMax,
};
