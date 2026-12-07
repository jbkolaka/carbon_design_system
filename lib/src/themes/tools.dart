/// Dart port of `packages/themes/tools.ts`.
///
/// Color adjustments are represented as simple helpers; for full color math,
/// use the generated token values in the app theme.

library;
String adjustLightness(String token, num shift) {
  // Placeholder: Carbon source uses a color library. In Flutter we keep token
  // values concrete in theme maps; this helper preserves API shape.
  return token;
}

String adjustAlpha(String token, num alpha) {
  return token;
}

const _numbers = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9'};

/// Format a token name into kebab-case (Carbon CSS token style).
String formatTokenName(String token) {
  var out = '';
  for (var i = 0; i < token.length; i++) {
    final ch = token[i];
    if (_numbers.contains(ch)) {
      out += '-${token.substring(i)}';
      break;
    }
    final isUpper = ch.toUpperCase() == ch && ch.toLowerCase() != ch;
    if (isUpper) {
      final prev = i > 0 ? token[i - 1] : null;
      final prevUpper = prev != null && prev.toUpperCase() == prev && prev.toLowerCase() != prev;
      if (prevUpper) {
        out += ch.toLowerCase();
        continue;
      }
      out += '-${ch.toLowerCase()}';
      continue;
    }
    out += ch;
  }
  return out;
}
