import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';

/// Layout values of the UI shell, derived from the design system variables.
abstract final class CUiShellStyles {
  /// Width of the expanded left panel (Carbon aside, 256).
  static const double panelWidth = 256;

  /// Width of the collapsed left rail (Carbon 2 column grid, 48).
  static const double railWidth = 48;

  /// Viewport below which the panel is collapsed by default.
  static const double narrowViewport = 672;

  /// Height of the panel header and footer.
  static const double headerHeight = spacing09;

  /// Size of the navigation icons.
  static const double iconSize = spacing05;

  /// Padding around the navigation list.
  static const EdgeInsets listPadding = EdgeInsets.symmetric(
    vertical: spacing03,
    horizontal: spacing03,
  );

  /// Padding around a navigation entry.
  static const EdgeInsets itemPadding = EdgeInsets.symmetric(
    horizontal: spacing04,
    vertical: spacing03,
  );
}
