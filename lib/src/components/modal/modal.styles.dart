import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';

import 'modal.props.dart';

/// Layout dimensions and theme token bindings for [CModal].
abstract final class CModalStyles {
  static const double smallWidth = 320;
  static const double mediumWidth = 480;
  static const double largeWidth = 640;
  static const double headerTopPadding = spacing06;
  static const double headerHorizontalPadding = spacing06;
  static const double bodyHorizontalPadding = spacing06;
  static const double bodyBottomPadding = spacing07;
  static const double footerPadding = spacing05;
  static const double titleFontSize = 20;
  static const double descriptionFontSize = 14;
  static const double borderWidth = 1;
  static const double actionHeight = spacing09;

  static double width(CModalSize size) => switch (size) {
    CModalSize.small => smallWidth,
    CModalSize.medium => mediumWidth,
    CModalSize.large => largeWidth,
  };

  static Color background(AppThemeTokens tokens) => tokens.layer01;
  static Color border(AppThemeTokens tokens) => tokens.borderSubtle01;
  static Color titleColor(AppThemeTokens tokens) => tokens.textPrimary;
  static Color descriptionColor(AppThemeTokens tokens) => tokens.textSecondary;

  static Color actionBackground(AppThemeTokens tokens, CModalActionKind kind) =>
      switch (kind) {
        CModalActionKind.primary => tokens.buttonPrimary,
        CModalActionKind.secondary => tokens.buttonSecondary,
        CModalActionKind.danger => tokens.buttonDangerPrimary,
      };

  static Color actionForeground(AppThemeTokens tokens, CModalActionKind kind) =>
      switch (kind) {
        CModalActionKind.primary => tokens.textOnColor,
        CModalActionKind.secondary => tokens.textOnColor,
        CModalActionKind.danger => tokens.textOnColor,
      };

  static Color disabledActionBackground(AppThemeTokens tokens) =>
      tokens.buttonDisabled;
}
