/// Dart port of `packages/layout/scss/_convert.scss` and convert helpers.
library;

const double baseFontSize = 16;

/// Convert px value to rem (numeric, base 16).
double rem(num px) => px / baseFontSize;

/// Convert px value to em (numeric, base 16).
double em(num px) => px / baseFontSize;

/// Identity px helper (keeps API parity).
double px(num value) => value.toDouble();
