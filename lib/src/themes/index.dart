/// Dart port of `packages/themes/index.ts`.
///
/// Exposes Carbon themes, v10 compatibility themes, token helpers, and
/// component token groups.

library;
export 'tools.dart';
export 'themes.dart';
export 'component_tokens.dart';
export 'tokens/index.dart';
import 'themes.dart' as v11;
import 'v10/index.dart' as v10;
import 'component_tokens.dart' as components;
import 'tokens/index.dart' as tokens;

export 'v10/index.dart' hide themes, white, g10, g90, g100;

/// v11 themes
const white = v11.white;
final g10 = v11.g10;
const g90 = v11.g90;
final g100 = v11.g100;
final themes = v11.themes;

/// v10 compatibility
const whiteV10 = v10.white;
const g10V10 = v10.g10;
const g90V10 = v10.g90;
const g100V10 = v10.g100;
const v10Themes = v10.themes;

/// component tokens
const buttonTokens = components.buttonTokens;
const tagTokens = components.tagTokens;
const notificationTokens = components.notificationTokens;
const statusTokens = components.statusTokens;
const contentSwitcherTokens = components.contentSwitcherTokens;

/// metadata
const unstableMetadata = tokens.unstableMetadata;
