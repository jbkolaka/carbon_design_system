import 'package:flutter/widgets.dart';

import '../../themes/variables.dart';

import 'tag.props.dart';

/// Sizing and color token resolvers for Carbon Tag.
abstract final class CTagStyles {
  /// Tag height for each [CTagSize].
  static double height(CTagSize size) => switch (size) {
    CTagSize.sm => 18.0,
    CTagSize.md => 24.0,
    CTagSize.lg => 32.0,
  };

  /// Font size for each [CTagSize].
  static double fontSize(CTagSize size) => switch (size) {
    CTagSize.sm => 12.0,
    CTagSize.md => 12.0,
    CTagSize.lg => 14.0,
  };

  /// Leading and close icon dimensions.
  static double iconSize(CTagSize size) => switch (size) {
    CTagSize.sm => 12.0,
    CTagSize.md => 14.0,
    CTagSize.lg => 16.0,
  };

  /// Horizontal inner padding for each [CTagSize].
  static EdgeInsets padding(
    CTagSize size, {
    bool hasLeadingIcon = false,
    bool hasCloseIcon = false,
  }) {
    final double h = size == CTagSize.lg
        ? spacing04 // 12.0
        : spacing03; // 8.0

    return EdgeInsets.only(
      left: hasLeadingIcon ? h * 0.75 : h,
      right: hasCloseIcon ? h * 0.5 : h,
    );
  }

  /// Gap between icons and tag text.
  static const double iconGap = spacing02; // 4.0

  /// Carbon rounded pill corner radius.
  static const BorderRadius borderRadius = BorderRadius.all(
    Radius.circular(100.0),
  );

  static Color _accent(CTagType type) => switch (type) {
    CTagType.red => const Color(0xFFDA1E28),
    CTagType.magenta => const Color(0xFFD02670),
    CTagType.purple => const Color(0xFF8A3FFC),
    CTagType.blue => const Color(0xFF0F62FE),
    CTagType.cyan => const Color(0xFF007D79),
    CTagType.teal => const Color(0xFF007D79),
    CTagType.green => const Color(0xFF198038),
    CTagType.gray => const Color(0xFF525252),
    CTagType.coolGray => const Color(0xFF4D5358),
    CTagType.warmGray => const Color(0xFF565151),
    _ => const Color(0xFF525252),
  };

  /// Resolves tag background color from the Carbon palette and active theme.
  static Color backgroundColor({
    required AppThemeTokens tokens,
    required CTagType type,
    required bool disabled,
    required bool isHovered,
    required bool isSelected,
  }) {
    if (disabled) return tokens.isDark ? tokens.layer02 : tokens.layer01;
    if (type == CTagType.outline) {
      if (isSelected) return tokens.layerSelected01;
      return isHovered ? tokens.layerHover01 : const Color(0x00000000);
    }
    if (type == CTagType.highContrast) return tokens.backgroundInverse;
    final accent = _accent(type);
    return accent.withValues(alpha: tokens.isDark ? 0.28 : 0.14);
  }

  /// Resolves tag foreground text and icon color.
  static Color textColor({
    required AppThemeTokens tokens,
    required CTagType type,
    required bool disabled,
  }) {
    if (disabled) return tokens.textDisabled;
    if (type == CTagType.outline) return tokens.textPrimary;
    if (type == CTagType.highContrast) return tokens.textInverse;
    return _accent(type);
  }

  /// Resolves tag border color.
  static Border? border({
    required AppThemeTokens tokens,
    required CTagType type,
    required bool disabled,
    required bool isSelected,
  }) {
    if (isSelected) {
      return Border.all(color: tokens.borderInteractive, width: 1.0);
    }
    if (type == CTagType.outline) {
      return Border.all(
        color: disabled ? tokens.borderDisabled : tokens.borderStrong01,
        width: 1.0,
      );
    }
    return null;
  }
}
