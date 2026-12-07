import 'package:flutter/material.dart';

import 'app_theme_tokens.dart';
export 'app_theme_tokens.dart';

/// Available theme modes matching the design system token sets.
enum AppThemeMode {
  white('White (Light)', Brightness.light),
  gray10('Gray 10 (Light)', Brightness.light),
  gray90('Gray 90 (Dark)', Brightness.dark),
  gray100('Gray 100 (Dark)', Brightness.dark);

  const AppThemeMode(this.displayName, this.brightness);

  final String displayName;
  final Brightness brightness;

  bool get isDark => brightness == Brightness.dark;
  bool get isLight => brightness == Brightness.light;

  /// Primary app theme that matches a device brightness.
  static AppThemeMode fromBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? gray100 : white;
}

/// Controller for reacting to and updating the current active theme.
class AppThemeController extends ValueNotifier<AppThemeMode> {
  AppThemeController([super.value = AppThemeMode.white]);

  /// Update active theme mode.
  void setThemeMode(AppThemeMode mode) {
    if (value != mode) {
      value = mode;
    }
  }

  /// Toggle between primary light (White) and primary dark (Gray 100).
  void toggleBrightness() {
    if (value.isDark) {
      value = AppThemeMode.white;
    } else {
      value = AppThemeMode.gray100;
    }
  }

  AppThemeMode get mode => value;
}

/// Builds Flutter [ThemeData] for the Carbon token sets.
class AppTheme {
  AppTheme._();

  static AppThemeTokens tokensFor(AppThemeMode mode) {
    switch (mode) {
      case AppThemeMode.white:
        return AppThemeTokens.white();
      case AppThemeMode.gray10:
        return AppThemeTokens.gray10();
      case AppThemeMode.gray90:
        return AppThemeTokens.gray90();
      case AppThemeMode.gray100:
        return AppThemeTokens.gray100();
    }
  }

  static ThemeData buildThemeData(AppThemeMode mode) {
    final tokens = tokensFor(mode);
    return ThemeData(
      extensions: <ThemeExtension<dynamic>>[tokens],
    );
  }
}
