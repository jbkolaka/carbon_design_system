/// Dart port of `packages/styles/scss/_reset.scss`.
///
/// In Flutter, baseline reset is handled by Material/Cupertino/widgets layer.
/// This module records Carbon reset intent and provides default text/background
/// application helpers via theme tokens.
library;

import 'package:flutter/widgets.dart';
import '../../themes/theme.dart';

class CarbonReset {
  const CarbonReset._();

  /// Applies Carbon-like base defaults to a subtree.
  static Widget apply({required Widget child, TextStyle? textStyle}) {
    return Builder(builder: (context) {
      final tokens = context.tokens;
      return DefaultTextStyle.merge(
        style: textStyle ??
            TextStyle(
              color: tokens.textPrimary,
              fontSize: 16,
              height: 1.0,
            ),
        child: ColoredBox(color: tokens.background, child: child),
      );
    });
  }
}
