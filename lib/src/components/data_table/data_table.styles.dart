import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';

/// Layout metrics and theme token bindings for [CDataTable].
abstract final class CDataTableStyles {
  static const double headerHeight = spacing07;
  static const double defaultRowHeight = spacing07;
  static const double cellHorizontalPadding = spacing05;
  static const double cellRightPadding = spacing05;
  static const double titleFontSize = 16;
  static const double descriptionFontSize = 14;
  static const double headerFontSize = 14;
  static const double cellFontSize = 14;
  static const double borderWidth = 1;

  static Color backgroundColor(AppThemeTokens tokens) => tokens.layer01;
  static Color headerBackgroundColor(AppThemeTokens tokens) => tokens.layer02;
  static Color borderColor(AppThemeTokens tokens) => tokens.borderSubtle01;
  static Color hoverColor(AppThemeTokens tokens) => tokens.layerHover01;
}
