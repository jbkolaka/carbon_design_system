import 'package:flutter/widgets.dart';
import '../../themes/variables.dart';

import 'tabs.props.dart';

/// Sizing and semantic color bindings for [CTabs].
abstract final class CTabsStyles {
  static const double smallTabHeight = spacing08;
  static const double mediumTabHeight = spacing09;
  static const double largeTabHeight = spacing10;
  static const double tabHorizontalPadding = spacing05;
  static const double tabVerticalPadding = spacing03;
  static const double iconSize = spacing05;
  static const double iconGap = spacing03;
  static const double indicatorWidth = spacing01;
  static const double separatorWidth = 1;
  static const double labelFontSize = 14;

  static double tabHeight(CTabsSize size) => switch (size) {
    CTabsSize.sm => smallTabHeight,
    CTabsSize.md => mediumTabHeight,
    CTabsSize.lg => largeTabHeight,
  };

  static Color background(AppThemeTokens tokens) => tokens.layer01;
  static Color text(AppThemeTokens tokens) => tokens.textPrimary;
  static Color inactiveText(AppThemeTokens tokens) => tokens.textSecondary;
  static Color disabledText(AppThemeTokens tokens) => tokens.textDisabled;
  static Color indicator(AppThemeTokens tokens) => tokens.linkPrimary;
  static Color separator(AppThemeTokens tokens) => tokens.borderSubtle01;
  static Color hover(AppThemeTokens tokens) => tokens.layerHover01;
  static Color focus(AppThemeTokens tokens) => tokens.focus;
}
