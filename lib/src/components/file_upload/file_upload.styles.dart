import 'package:flutter/widgets.dart';
import '../../themes/variables.dart';

/// Layout and theme token bindings for [CFileUpload].
abstract final class CFileUploadStyles {
  static const double outerPadding = spacing05;
  static const double sectionGap = spacing03;
  static const double fileRowHeight = spacing09;
  static const double iconSize = spacing06;
  static const double borderWidth = 1;
  static const double titleFontSize = 16;
  static const double bodyFontSize = 14;
  static const double captionFontSize = 12;

  static Color background(AppThemeTokens tokens) => tokens.layer01;
  static Color border(AppThemeTokens tokens) => tokens.borderSubtle01;
  static Color borderStrong(AppThemeTokens tokens) => tokens.borderStrong01;
  static Color text(AppThemeTokens tokens) => tokens.textPrimary;
  static Color secondaryText(AppThemeTokens tokens) => tokens.textSecondary;
  static Color icon(AppThemeTokens tokens) => tokens.iconPrimary;
  static Color hover(AppThemeTokens tokens) => tokens.layerHover01;
  static Color interactive(AppThemeTokens tokens) => tokens.buttonPrimary;
  static Color error(AppThemeTokens tokens) => tokens.supportError;
}
