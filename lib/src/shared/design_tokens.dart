/// Shared design-token helpers (component state + colours) for Carbon widgets.
library;

import 'package:flutter/material.dart';

/// Interaction state for Carbon widgets.
enum CWidgetState { enabled, focused, disabled }

/// Carbon colour palette helpers.
abstract final class CColors {
  static const Color white0 = Color(0xFFFFFFFF);
  static const Color black100 = Color(0xFF000000);
  static const Color gray10 = Color(0xFF6F6F6F);
  static const Color gray20 = Color(0xFF424242);
  static const Color gray30 = Color(0xFF525252);
  static const Color gray50 = Color(0xFF8D8D8D);
  static const Color gray60 = Color(0xFF6F6F6F);
  static const Color gray70 = Color(0xFF8D8D8D);
  static const Color gray80 = Color(0xFF393939);
  static const Color gray90 = Color(0xFF262626);
  static const Color gray100 = Color(0xFF161616);
  static const Color blue40 = Color(0xFF0062FF);
  static const Color blue50 = Color(0xFF0043CE);
  static const Color blue60 = Color(0xFF0062FF);
  static const Color green40 = Color(0xFF006400);
  static const Color red50 = Color(0xFFDA1E28);
  static const Color red60 = Color(0xFFBA1B23);
  static const Color yellow30 = Color(0xFFF1C21B);
  static const Color transparent = Color(0x00000000);

  // Carbon chart palette, kept in one place for chart components.
  static const List<Color> chartCategorical = [
    Color(0xFF6929C4),
    Color(0xFF1192E8),
    Color(0xFF005D5D),
    Color(0xFF9F1853),
    Color(0xFFFA4D56),
    Color(0xFF570408),
    Color(0xFF198038),
    Color(0xFF002D9C),
    Color(0xFFB28600),
    Color(0xFF009D9A),
    Color(0xFF8A3800),
    Color(0xFF8A3FFC),
    Color(0xFF007D79),
    Color(0xFF5B0E4E),
  ];
}

/// Carbon font family helpers.
abstract final class CFonts {
  static const String primaryRegular = 'IBM Plex Sans';
  static const String primarySemibold = 'IBM Plex Sans';
}

/// AI illustration palette helpers.
abstract final class AI {
  static const Color aISlugDarkThemeEnabledAISlugGradientBackground = Color(
    0xFF161616,
  );
  static const Color aISlugDarkThemeEnabledAISlugGradientStop1 = Color(
    0xFF0F62FE,
  );
  static const Color aISlugDarkThemeEnabledAISlugGradientStop2 = Color(
    0xFF0062FF,
  );
  static const Color aISlugLightThemeEnabledAISlugGradientBackground = Color(
    0xFFF4F4F4,
  );
  static const Color aISlugLightThemeEnabledAISlugGradientStop1 = Color(
    0xFF161616,
  );
  static const Color aISlugLightThemeEnabledAISlugGradientStop2 = Color(
    0xFF393939,
  );
}
