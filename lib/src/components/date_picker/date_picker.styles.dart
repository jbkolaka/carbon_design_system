import 'package:flutter/material.dart';
import '../../themes/variables.dart';

/// Layout and theme bindings for [CDatePicker].
abstract final class CDatePickerStyles {
  static const double fieldHeight = spacing09;
  static const double horizontalPadding = spacing04;
  static const double helperTopSpacing = spacing02;
  static const double helperFontSize = 12;
  static const double labelFontSize = 14;
  static const double fieldFontSize = 14;
  static const double borderWidth = 1;

  static Color fieldBackground(AppThemeTokens tokens) => tokens.field01;
  static Color fieldHover(AppThemeTokens tokens) => tokens.fieldHover01;
  static Color border(AppThemeTokens tokens) => tokens.borderStrong01;
  static Color focus(AppThemeTokens tokens) => tokens.focus;
  static Color text(AppThemeTokens tokens) => tokens.textPrimary;
  static Color secondaryText(AppThemeTokens tokens) => tokens.textSecondary;
  static Color disabledText(AppThemeTokens tokens) => tokens.textDisabled;
  static Color icon(AppThemeTokens tokens) => tokens.iconPrimary;
}
