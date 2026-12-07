/// Dart port of `packages/themes/v10/index.ts`.
library;
import 'white.dart' as white_theme;
import 'g10.dart' as g10_theme;
import 'g90.dart' as g90_theme;
import 'g100.dart' as g100_theme;

export 'white.dart';
export 'g10.dart';
export 'g90.dart';
export 'g100.dart';
export 'tokens.dart';

const Map<String, Map<String, String>> themes = {
  'white': white_theme.white,
  'g10': g10_theme.g10,
  'g90': g90_theme.g90,
  'g100': g100_theme.g100,
};

const Map<String, String> white = white_theme.white;
const Map<String, String> g10 = g10_theme.g10;
const Map<String, String> g90 = g90_theme.g90;
const Map<String, String> g100 = g100_theme.g100;
