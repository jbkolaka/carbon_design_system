import 'package:flutter/widgets.dart';
import '../../themes/variables.dart';

import 'treeview.props.dart';

/// Row dimensions and semantic theme colors for [CTreeView].
abstract final class CTreeViewStyles {
  static const double smallRowHeight = spacing07;
  static const double mediumRowHeight = spacing08;
  static const double largeRowHeight = spacing09;
  static const double rowHorizontalPadding = spacing03;
  static const double rowIndent = spacing05;
  static const double disclosureSize = spacing06;
  static const double iconSize = spacing05;
  static const double iconGap = spacing03;
  static const double labelFontSize = 14;
  static const double focusWidth = 2;

  static double rowHeight(CTreeViewSize size) => switch (size) {
    CTreeViewSize.sm => smallRowHeight,
    CTreeViewSize.md => mediumRowHeight,
    CTreeViewSize.lg => largeRowHeight,
  };

  static Color background(AppThemeTokens tokens) => tokens.layer01;
  static Color text(AppThemeTokens tokens) => tokens.textPrimary;
  static Color textDisabled(AppThemeTokens tokens) => tokens.textDisabled;
  static Color icon(AppThemeTokens tokens) => tokens.iconPrimary;
  static Color hover(AppThemeTokens tokens) => tokens.layerHover01;
  static Color selected(AppThemeTokens tokens) => tokens.layerSelected01;
  static Color focus(AppThemeTokens tokens) => tokens.focus;
}
