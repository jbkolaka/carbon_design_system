//
// Software Name: Carbon Design System Flutter
// SPDX-FileCopyrightText: Copyright (c) IBM Corp.
// SPDX-License-Identifier: Apache-2.0
//
// This software is distributed under the Apache-2.0 license,
// the text of which is available at https://www.apache.org/licenses/LICENSE-2.0
// or see the "LICENSE" file for more details.
//
// Software description: Flutter library of reusable graphical components
//

import 'package:material_ui/material_ui.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_theme_contract/theme/scheme/responsive/carbon_window_size_class.dart';
import 'package:carbon_theme_contract/theme/scheme/typography/carbon_system_monospace_font.dart';

/// Provides responsive text styles based on the Carbon design system.
///
/// The [CarbonTypography] class offers a centralized and scalable way to define and access
/// typography styles that adapt to the screen size (mobile vs tablet).
///
/// These styles rely on the current [CarbonWindowWidthSizeClass] and design tokens
/// defined in [CarbonFontSemanticTokens] from the [CarbonTheme].
///
/// ### Usage example:
///
/// ```dart
/// Text(
///   'Page title',
///   style: CarbonTheme.of(context).typographyTokens.typeDisplayLarge(context),
/// );
/// ```
///
/// ### Responsive behavior:
///
/// Internally, styles are adapted using [CarbonWindowSizeClassUtil] to determine the current
/// device size class (extraCompact, compact, or medium), and values are selected
/// accordingly via `selectMobileTablet`.
///
/// You can override any parameter (e.g., `color`) using `.copyWith()`:
///
/// ```dart
/// CarbonTheme.of(context).typographyTokens.typeDisplayLarge(context).copyWith(color: CarbonTheme.of(context).colorScheme(context).contentMuted)
/// ```
///
class CarbonTypography {
  TextStyle typeDisplayLarge(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeDisplayLargeMobile,
        tablet: theme.fontTokens.sizeDisplayLargeTablet,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingDisplayLargeMobile,
        tablet: theme.fontTokens.letterSpacingDisplayLargeTablet,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightDisplayLargeMobile /
            theme.fontTokens.sizeDisplayLargeMobile,
        tablet:
            theme.fontTokens.lineHeightDisplayLargeTablet /
            theme.fontTokens.sizeDisplayLargeTablet,
      ),
      fontWeight: theme.fontTokens.weightHeading,
    );
  }

  /// Display
  TextStyle typeDisplayMedium(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeDisplayMediumMobile,
        tablet: theme.fontTokens.sizeDisplayMediumTablet,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingDisplayMediumMobile,
        tablet: theme.fontTokens.letterSpacingDisplayMediumTablet,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightDisplayMediumMobile /
            theme.fontTokens.sizeDisplayMediumMobile,
        tablet:
            theme.fontTokens.lineHeightDisplayMediumTablet /
            theme.fontTokens.sizeDisplayMediumTablet,
      ),
      fontWeight: theme.fontTokens.weightHeading,
    );
  }

  TextStyle typeDisplaySmall(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeDisplaySmallMobile,
        tablet: theme.fontTokens.sizeDisplaySmallTablet,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingDisplaySmallMobile,
        tablet: theme.fontTokens.letterSpacingDisplaySmallTablet,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightDisplaySmallMobile /
            theme.fontTokens.sizeDisplaySmallMobile,
        tablet:
            theme.fontTokens.lineHeightDisplaySmallTablet /
            theme.fontTokens.sizeDisplaySmallTablet,
      ),
      fontWeight: theme.fontTokens.weightHeading,
    );
  }

  /// Heading
  TextStyle typeHeadingXLarge(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeHeadingXlargeMobile,
        tablet: theme.fontTokens.sizeHeadingXlargeTablet,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingHeadingXlargeMobile,
        tablet: theme.fontTokens.letterSpacingHeadingXlargeTablet,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightHeadingXlargeMobile /
            theme.fontTokens.sizeHeadingXlargeMobile,
        tablet:
            theme.fontTokens.lineHeightHeadingXlargeTablet /
            theme.fontTokens.sizeHeadingXlargeTablet,
      ),
      fontWeight: theme.fontTokens.weightHeading,
    );
  }

  TextStyle typeHeadingLarge(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeHeadingLargeMobile,
        tablet: theme.fontTokens.sizeHeadingLargeTablet,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingHeadingLargeMobile,
        tablet: theme.fontTokens.letterSpacingHeadingLargeTablet,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightHeadingLargeMobile /
            theme.fontTokens.sizeHeadingLargeMobile,
        tablet:
            theme.fontTokens.lineHeightHeadingLargeTablet /
            theme.fontTokens.sizeHeadingLargeTablet,
      ),
      fontWeight: theme.fontTokens.weightHeading,
    );
  }

  TextStyle typeHeadingMedium(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeHeadingMediumMobile,
        tablet: theme.fontTokens.sizeHeadingMediumTablet,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingHeadingMediumMobile,
        tablet: theme.fontTokens.letterSpacingHeadingMediumTablet,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightHeadingMediumMobile /
            theme.fontTokens.sizeHeadingMediumMobile,
        tablet:
            theme.fontTokens.lineHeightHeadingMediumTablet /
            theme.fontTokens.sizeHeadingMediumTablet,
      ),
      fontWeight: theme.fontTokens.weightHeading,
    );
  }

  TextStyle typeHeadingSmall(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeHeadingSmallMobile,
        tablet: theme.fontTokens.sizeHeadingSmallTablet,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingHeadingSmallMobile,
        tablet: theme.fontTokens.letterSpacingHeadingSmallTablet,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightHeadingSmallMobile /
            theme.fontTokens.sizeHeadingSmallMobile,
        tablet:
            theme.fontTokens.lineHeightHeadingSmallTablet /
            theme.fontTokens.sizeHeadingSmallTablet,
      ),
      fontWeight: theme.fontTokens.weightHeading,
    );
  }

  /// Body Default
  TextStyle typeBodyDefaultLarge(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeBodyLargeMobile,
        tablet: theme.fontTokens.sizeBodyLargeTablet,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingBodyLargeMobile,
        tablet: theme.fontTokens.letterSpacingBodyLargeTablet,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightBodyLargeMobile /
            theme.fontTokens.sizeBodyLargeMobile,
        tablet:
            theme.fontTokens.lineHeightBodyLargeTablet /
            theme.fontTokens.sizeBodyLargeTablet,
      ),
      fontWeight: theme.fontTokens.weightBodyDefault,
    );
  }

  TextStyle typeBodyDefaultMedium(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeBodyMediumMobile,
        tablet: theme.fontTokens.sizeBodyMediumTablet,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingBodyMediumMobile,
        tablet: theme.fontTokens.letterSpacingBodyMediumTablet,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightBodyMediumMobile /
            theme.fontTokens.sizeBodyMediumMobile,
        tablet:
            theme.fontTokens.lineHeightBodyMediumTablet /
            theme.fontTokens.sizeBodyMediumTablet,
      ),
      fontWeight: theme.fontTokens.weightBodyDefault,
    );
  }

  TextStyle typeBodyDefaultSmall(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeBodySmallMobile,
        tablet: theme.fontTokens.sizeBodySmallTablet,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingBodySmallMobile,
        tablet: theme.fontTokens.letterSpacingBodySmallTablet,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightBodySmallMobile /
            theme.fontTokens.sizeBodySmallMobile,
        tablet:
            theme.fontTokens.lineHeightBodySmallTablet /
            theme.fontTokens.sizeBodySmallTablet,
      ),
      fontWeight: theme.fontTokens.weightBodyDefault,
    );
  }

  /// Body Moderate
  TextStyle typeBodyModerateLarge(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeBodyLargeMobile,
        tablet: theme.fontTokens.sizeBodyLargeTablet,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingBodyLargeMobile,
        tablet: theme.fontTokens.letterSpacingBodyLargeTablet,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightBodyLargeMobile /
            theme.fontTokens.sizeBodyLargeMobile,
        tablet:
            theme.fontTokens.lineHeightBodyLargeTablet /
            theme.fontTokens.sizeBodyLargeTablet,
      ),
      fontWeight: theme.fontTokens.weightBodyModerate,
    );
  }

  TextStyle typeBodyModerateMedium(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeBodyMediumMobile,
        tablet: theme.fontTokens.sizeBodyMediumTablet,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingBodyMediumMobile,
        tablet: theme.fontTokens.letterSpacingBodyMediumTablet,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightBodyMediumMobile /
            theme.fontTokens.sizeBodyMediumMobile,
        tablet:
            theme.fontTokens.lineHeightBodyMediumTablet /
            theme.fontTokens.sizeBodyMediumTablet,
      ),
      fontWeight: theme.fontTokens.weightBodyModerate,
    );
  }

  TextStyle typeBodyModerateSmall(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeBodySmallMobile,
        tablet: theme.fontTokens.sizeBodySmallTablet,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingBodySmallMobile,
        tablet: theme.fontTokens.letterSpacingBodySmallTablet,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightBodySmallMobile /
            theme.fontTokens.sizeBodySmallMobile,
        tablet:
            theme.fontTokens.lineHeightBodySmallTablet /
            theme.fontTokens.sizeBodySmallTablet,
      ),
      fontWeight: theme.fontTokens.weightBodyModerate,
    );
  }

  /// Body Strong
  TextStyle typeBodyStrongLarge(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeBodyLargeTablet,
        tablet: theme.fontTokens.sizeBodyLargeTablet,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingBodyLargeMobile,
        tablet: theme.fontTokens.letterSpacingBodyLargeTablet,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightBodyLargeMobile /
            theme.fontTokens.sizeBodyLargeMobile,
        tablet:
            theme.fontTokens.lineHeightBodyLargeTablet /
            theme.fontTokens.sizeBodyLargeTablet,
      ),
      fontWeight: theme.fontTokens.weightBodyStrong,
    );
  }

  TextStyle typeBodyStrongMedium(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeBodyMediumTablet,
        tablet: theme.fontTokens.sizeBodyMediumTablet,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingBodyMediumMobile,
        tablet: theme.fontTokens.letterSpacingBodyMediumTablet,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightBodyMediumMobile /
            theme.fontTokens.sizeBodyMediumMobile,
        tablet:
            theme.fontTokens.lineHeightBodyMediumTablet /
            theme.fontTokens.sizeBodyMediumTablet,
      ),
      fontWeight: theme.fontTokens.weightBodyStrong,
    );
  }

  TextStyle typeBodyStrongSmall(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeBodySmallTablet,
        tablet: theme.fontTokens.sizeBodySmallTablet,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingBodySmallMobile,
        tablet: theme.fontTokens.letterSpacingBodySmallTablet,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightBodySmallMobile /
            theme.fontTokens.sizeBodySmallMobile,
        tablet:
            theme.fontTokens.lineHeightBodySmallTablet /
            theme.fontTokens.sizeBodySmallTablet,
      ),
      fontWeight: theme.fontTokens.weightBodyStrong,
    );
  }

  /// Label Default
  TextStyle typeLabelDefaultXLarge(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeLabelXlarge,
        tablet: theme.fontTokens.sizeLabelXlarge,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingLabelXlarge,
        tablet: theme.fontTokens.letterSpacingLabelXlarge,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightLabelXlarge /
            theme.fontTokens.sizeLabelXlarge,
        tablet:
            theme.fontTokens.lineHeightLabelXlarge /
            theme.fontTokens.sizeLabelXlarge,
      ),
      fontWeight: theme.fontTokens.weightLabelDefault,
    );
  }

  TextStyle typeLabelDefaultLarge(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeLabelLarge,
        tablet: theme.fontTokens.sizeLabelLarge,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingLabelLarge,
        tablet: theme.fontTokens.letterSpacingLabelLarge,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightLabelLarge /
            theme.fontTokens.sizeLabelLarge,
        tablet:
            theme.fontTokens.lineHeightLabelLarge /
            theme.fontTokens.sizeLabelLarge,
      ),
      fontWeight: theme.fontTokens.weightLabelDefault,
    );
  }

  TextStyle typeLabelDefaultMedium(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeLabelMedium,
        tablet: theme.fontTokens.sizeLabelMedium,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingLabelMedium,
        tablet: theme.fontTokens.letterSpacingLabelMedium,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightLabelMedium /
            theme.fontTokens.sizeLabelMedium,
        tablet:
            theme.fontTokens.lineHeightLabelMedium /
            theme.fontTokens.sizeLabelMedium,
      ),
      fontWeight: theme.fontTokens.weightLabelDefault,
    );
  }

  TextStyle typeLabelDefaultSmall(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeLabelSmall,
        tablet: theme.fontTokens.sizeLabelSmall,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingLabelSmall,
        tablet: theme.fontTokens.letterSpacingLabelSmall,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightLabelSmall /
            theme.fontTokens.sizeLabelSmall,
        tablet:
            theme.fontTokens.lineHeightLabelSmall /
            theme.fontTokens.sizeLabelSmall,
      ),
      fontWeight: theme.fontTokens.weightLabelDefault,
    );
  }

  /// Label Moderate
  TextStyle typeLabelModerateXLarge(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeLabelXlarge,
        tablet: theme.fontTokens.sizeLabelXlarge,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingLabelXlarge,
        tablet: theme.fontTokens.letterSpacingLabelXlarge,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightLabelXlarge /
            theme.fontTokens.sizeLabelXlarge,
        tablet:
            theme.fontTokens.lineHeightLabelXlarge /
            theme.fontTokens.sizeLabelXlarge,
      ),
      fontWeight: theme.fontTokens.weightLabelModerate,
    );
  }

  TextStyle typeLabelModerateLarge(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeLabelLarge,
        tablet: theme.fontTokens.sizeLabelLarge,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingLabelLarge,
        tablet: theme.fontTokens.letterSpacingLabelLarge,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightLabelLarge /
            theme.fontTokens.sizeLabelLarge,
        tablet:
            theme.fontTokens.lineHeightLabelLarge /
            theme.fontTokens.sizeLabelLarge,
      ),
      fontWeight: theme.fontTokens.weightLabelModerate,
    );
  }

  TextStyle typeLabelModerateMedium(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeLabelMedium,
        tablet: theme.fontTokens.sizeLabelMedium,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingLabelMedium,
        tablet: theme.fontTokens.letterSpacingLabelMedium,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightLabelMedium /
            theme.fontTokens.sizeLabelMedium,
        tablet:
            theme.fontTokens.lineHeightLabelMedium /
            theme.fontTokens.sizeLabelMedium,
      ),
      fontWeight: theme.fontTokens.weightLabelModerate,
    );
  }

  TextStyle typeLabelModerateSmall(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeLabelSmall,
        tablet: theme.fontTokens.sizeLabelSmall,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingLabelSmall,
        tablet: theme.fontTokens.letterSpacingLabelSmall,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightLabelSmall /
            theme.fontTokens.sizeLabelSmall,
        tablet:
            theme.fontTokens.lineHeightLabelSmall /
            theme.fontTokens.sizeLabelSmall,
      ),
      fontWeight: theme.fontTokens.weightLabelModerate,
    );
  }

  /// Label Strong
  TextStyle typeLabelStrongXLarge(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeLabelXlarge,
        tablet: theme.fontTokens.sizeLabelXlarge,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingLabelXlarge,
        tablet: theme.fontTokens.letterSpacingLabelXlarge,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightLabelXlarge /
            theme.fontTokens.sizeLabelXlarge,
        tablet:
            theme.fontTokens.lineHeightLabelXlarge /
            theme.fontTokens.sizeLabelXlarge,
      ),
      fontWeight: theme.fontTokens.weightLabelStrong,
    );
  }

  TextStyle typeLabelStrongLarge(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeLabelLarge,
        tablet: theme.fontTokens.sizeLabelLarge,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingLabelLarge,
        tablet: theme.fontTokens.letterSpacingLabelLarge,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightLabelLarge /
            theme.fontTokens.sizeLabelLarge,
        tablet:
            theme.fontTokens.lineHeightLabelLarge /
            theme.fontTokens.sizeLabelLarge,
      ),
      fontWeight: theme.fontTokens.weightLabelStrong,
    );
  }

  TextStyle typeLabelStrongMedium(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeLabelMedium,
        tablet: theme.fontTokens.sizeLabelMedium,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingLabelMedium,
        tablet: theme.fontTokens.letterSpacingLabelMedium,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightLabelMedium /
            theme.fontTokens.sizeLabelMedium,
        tablet:
            theme.fontTokens.lineHeightLabelMedium /
            theme.fontTokens.sizeLabelMedium,
      ),
      fontWeight: theme.fontTokens.weightLabelStrong,
    );
  }

  TextStyle typeLabelStrongSmall(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: theme.fontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeLabelSmall,
        tablet: theme.fontTokens.sizeLabelSmall,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingLabelSmall,
        tablet: theme.fontTokens.letterSpacingLabelSmall,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightLabelSmall /
            theme.fontTokens.sizeLabelSmall,
        tablet:
            theme.fontTokens.lineHeightLabelSmall /
            theme.fontTokens.sizeLabelSmall,
      ),
      fontWeight: theme.fontTokens.weightLabelStrong,
    );
  }

  TextStyle typeCodeMedium(BuildContext context) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    final theme = CarbonTheme.of(context);

    return TextStyle(
      fontFamily: carbonSystemMonospaceFontFamily,
      fontSize: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.sizeCodeMedium,
        tablet: theme.fontTokens.sizeCodeMedium,
      ),
      letterSpacing: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: theme.fontTokens.letterSpacingCodeMedium,
        tablet: theme.fontTokens.letterSpacingCodeMedium,
      ),
      height: CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile:
            theme.fontTokens.lineHeightCodeMedium /
            theme.fontTokens.sizeCodeMedium,
        tablet:
            theme.fontTokens.lineHeightCodeMedium /
            theme.fontTokens.sizeCodeMedium,
      ),
      fontWeight: theme.fontTokens.weightCode,
    );
  }
}
