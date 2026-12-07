import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';

import 'content_switcher.props.dart';

/// Sizing and theme token bindings for [CContentSwitcher].
abstract final class CContentSwitcherStyles {
  static const double smallHeight = spacing07;
  static const double mediumHeight = spacing08;
  static const double largeHeight = spacing09;
  static const double iconSize = spacing05;
  static const double iconGap = spacing03;
  static const double horizontalPadding = spacing05;
  static const double borderWidth = 1;

  static double height(CContentSwitcherSize size) => switch (size) {
    CContentSwitcherSize.sm => smallHeight,
    CContentSwitcherSize.md => mediumHeight,
    CContentSwitcherSize.lg => largeHeight,
  };

  static Color background(AppThemeTokens tokens) => tokens.layer01;

  static Color selectedBackground(AppThemeTokens tokens) =>
      tokens.layerSelected01;

  static Color selectedBorder(AppThemeTokens tokens) => tokens.borderStrong01;

  static Color foreground(AppThemeTokens tokens) => tokens.textPrimary;

  static Color inactiveForeground(AppThemeTokens tokens) =>
      tokens.textSecondary;
}
