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
import 'package:carbon_theme_contract/theme/scheme/responsive/carbon_window_size_class.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_size_semantic_tokens.dart';

/// Responsive size token scheme for Carbon Flutter.
///
/// Provides dynamic access to all size tokens depending on the current window width size class (mobile/tablet).
/// Use [CarbonSizeScheme.fromContext] to get an instance, then access any spacing token with the correct value for the device size.
///
/// Example:
/// ```dart
/// final sizeScheme = CarbonSizeScheme.fromContext(context: context, sizeTokens: CarbonTheme.of(context).sizeTokens);
/// final padding = sizeScheme.scaledMedium;
/// ```
class CarbonSizeScheme {
  /// The underlying semantic size tokens.
  final CarbonSizeSemanticTokens sizeTokens;

  /// The current window width size class.
  final CarbonWindowWidthSizeClass sizeClass;

  CarbonSizeScheme._({required this.sizeTokens, required this.sizeClass});

  /// Factory to create a responsive [CarbonSizeScheme] from context and size tokens.
  factory CarbonSizeScheme.fromContext({
    required BuildContext context,
    required CarbonSizeSemanticTokens sizeTokens,
  }) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    return CarbonSizeScheme._(sizeTokens: sizeTokens, sizeClass: sizeClass);
  }

  /// Responsive `size` tokens (mobile/tablet)

  /// IconWithBodySmall
  double get iconWithBodySmallSizeSmall =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.iconWithBodySmallSizeSmallMobile,
        tablet: sizeTokens.iconWithBodySmallSizeSmallTablet,
      );

  double get iconWithBodySmallSizeMedium =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.iconWithBodySmallSizeMediumMobile,
        tablet: sizeTokens.iconWithBodySmallSizeMediumTablet,
      );

  double get iconWithBodySmallSizeLarge =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.iconWithBodySmallSizeLargeMobile,
        tablet: sizeTokens.iconWithBodySmallSizeLargeTablet,
      );

  /// IconWithBodyMedium

  double get iconWithBodyMediumSizeSmall =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.iconWithBodyMediumSizeSmallMobile,
        tablet: sizeTokens.iconWithBodyMediumSizeSmallTablet,
      );

  double get iconWithBodyMediumSizeMedium =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.iconWithBodyMediumSizeMediumMobile,
        tablet: sizeTokens.iconWithBodyMediumSizeMediumTablet,
      );

  double get iconWithBodyMediumSizeLarge =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.iconWithBodyMediumSizeLargeMobile,
        tablet: sizeTokens.iconWithBodyMediumSizeLargeTablet,
      );

  /// IconWithBodyLarge

  double get iconWithBodyLargeSizeSmall =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.iconWithBodyLargeSizeSmallMobile,
        tablet: sizeTokens.iconWithBodyLargeSizeSmallTablet,
      );

  double get iconWithBodyLargeSizeMedium =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.iconWithBodyLargeSizeMediumMobile,
        tablet: sizeTokens.iconWithBodyLargeSizeMediumTablet,
      );

  double get iconWithBodyLargeSizeLarge =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.iconWithBodyLargeSizeLargeMobile,
        tablet: sizeTokens.iconWithBodyLargeSizeLargeTablet,
      );

  /// IconWithHeadingSmall
  double get iconWithHeadingSmallSizeSmall =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.iconWithHeadingSmallSizeSmallMobile,
        tablet: sizeTokens.iconWithHeadingSmallSizeSmallTablet,
      );

  double get iconWithHeadingSmallSizeMedium =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.iconWithHeadingSmallSizeMediumMobile,
        tablet: sizeTokens.iconWithHeadingSmallSizeMediumTablet,
      );

  double get iconWithHeadingSmallSizeLarge =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.iconWithHeadingSmallSizeLargeMobile,
        tablet: sizeTokens.iconWithHeadingSmallSizeLargeTablet,
      );

  /// IconWithHeadingMedium
  double get iconWithHeadingMediumSizeSmall =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.iconWithHeadingMediumSizeSmallMobile,
        tablet: sizeTokens.iconWithHeadingMediumSizeSmallTablet,
      );

  double get iconWithHeadingMediumSizeMedium =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.iconWithHeadingMediumSizeMediumMobile,
        tablet: sizeTokens.iconWithHeadingMediumSizeMediumTablet,
      );

  double get iconWithHeadingMediumSizeLarge =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.iconWithHeadingMediumSizeLargeMobile,
        tablet: sizeTokens.iconWithHeadingMediumSizeLargeTablet,
      );

  /// IconWithHeadingLarge
  double get iconWithHeadingLargeSizeSmall =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.iconWithHeadingLargeSizeSmallMobile,
        tablet: sizeTokens.iconWithHeadingLargeSizeSmallTablet,
      );

  double get iconWithHeadingLargeSizeMedium =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.iconWithHeadingLargeSizeMediumMobile,
        tablet: sizeTokens.iconWithHeadingLargeSizeMediumTablet,
      );

  double get iconWithHeadingLargeSizeLarge =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.iconWithHeadingLargeSizeLargeMobile,
        tablet: sizeTokens.iconWithHeadingLargeSizeLargeTablet,
      );

  /// IconWithHeadingExtraLarge
  double get iconWithHeadingExtraLargeSizeSmall =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.iconWithHeadingXlargeSizeSmallMobile,
        tablet: sizeTokens.iconWithHeadingXlargeSizeSmallTablet,
      );

  double get iconWithHeadingExtraLargeSizeMedium =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.iconWithHeadingXlargeSizeMediumMobile,
        tablet: sizeTokens.iconWithHeadingXlargeSizeMediumTablet,
      );

  double get iconWithHeadingExtraLargeSizeLarge =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.iconWithHeadingXlargeSizeLargeMobile,
        tablet: sizeTokens.iconWithHeadingXlargeSizeLargeTablet,
      );

  /// MaxWidthDisplay
  double get maxWidthDisplaySmall => CarbonWindowSizeClassUtil.selectMobileTablet(
    sizeClass: sizeClass,
    mobile: sizeTokens.maxWidthDisplaySmallMobile,
    tablet: sizeTokens.maxWidthDisplaySmallTablet,
  );

  double get maxWidthDisplayMedium =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.maxWidthDisplayMediumMobile,
        tablet: sizeTokens.maxWidthDisplayMediumTablet,
      );

  double get maxWidthDisplayLarge => CarbonWindowSizeClassUtil.selectMobileTablet(
    sizeClass: sizeClass,
    mobile: sizeTokens.maxWidthDisplayLargeMobile,
    tablet: sizeTokens.maxWidthDisplayLargeTablet,
  );

  /// MaxWidthHeading
  double get maxWidthHeadingSmall => CarbonWindowSizeClassUtil.selectMobileTablet(
    sizeClass: sizeClass,
    mobile: sizeTokens.maxWidthHeadingSmallMobile,
    tablet: sizeTokens.maxWidthHeadingSmallTablet,
  );

  double get maxWidthHeadingMedium =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.maxWidthHeadingMediumMobile,
        tablet: sizeTokens.maxWidthHeadingMediumTablet,
      );

  double get maxWidthHeadingLarge => CarbonWindowSizeClassUtil.selectMobileTablet(
    sizeClass: sizeClass,
    mobile: sizeTokens.maxWidthHeadingLargeMobile,
    tablet: sizeTokens.maxWidthHeadingLargeTablet,
  );

  double get maxWidthHeadingExtraLarge =>
      CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: sizeTokens.maxWidthHeadingXlargeMobile,
        tablet: sizeTokens.maxWidthHeadingXlargeTablet,
      );

  /// MaxWidthBody
  double get maxWidthBodySmall => CarbonWindowSizeClassUtil.selectMobileTablet(
    sizeClass: sizeClass,
    mobile: sizeTokens.maxWidthBodySmallMobile,
    tablet: sizeTokens.maxWidthBodySmallTablet,
  );

  double get maxWidthBodyMedium => CarbonWindowSizeClassUtil.selectMobileTablet(
    sizeClass: sizeClass,
    mobile: sizeTokens.maxWidthBodyMediumMobile,
    tablet: sizeTokens.maxWidthBodyMediumTablet,
  );

  double get maxWidthBodyLarge => CarbonWindowSizeClassUtil.selectMobileTablet(
    sizeClass: sizeClass,
    mobile: sizeTokens.maxWidthBodyLargeMobile,
    tablet: sizeTokens.maxWidthBodyLargeTablet,
  );

  /// MaxWidthLabel
  double get maxWidthLabelSmall => CarbonWindowSizeClassUtil.selectMobileTablet(
    sizeClass: sizeClass,
    mobile: sizeTokens.maxWidthLabelSmallMobile,
    tablet: sizeTokens.maxWidthLabelSmallTablet,
  );

  double get maxWidthLabelMedium => CarbonWindowSizeClassUtil.selectMobileTablet(
    sizeClass: sizeClass,
    mobile: sizeTokens.maxWidthLabelMediumMobile,
    tablet: sizeTokens.maxWidthLabelMediumTablet,
  );

  double get maxWidthLabelLarge => CarbonWindowSizeClassUtil.selectMobileTablet(
    sizeClass: sizeClass,
    mobile: sizeTokens.maxWidthLabelLargeMobile,
    tablet: sizeTokens.maxWidthLabelLargeTablet,
  );

  double get maxWidthLabelXLarge => CarbonWindowSizeClassUtil.selectMobileTablet(
    sizeClass: sizeClass,
    mobile: sizeTokens.maxWidthLabelXlargeMobile,
    tablet: sizeTokens.maxWidthLabelXlargeTablet,
  );

  double get maxWidthBoxedText => CarbonWindowSizeClassUtil.selectMobileTablet(
    sizeClass: sizeClass,
    mobile: sizeTokens.maxWidthBoxedTextMobile,
    tablet: sizeTokens.maxWidthBoxedTextTablet,
  );

  /// Non-responsive tokens (direct mapping)

  /// iconDecorative
  double get iconDecorativeExtraExtraSmall => sizeTokens.iconDecorative2xsmall;
  double get iconDecorativeExtraSmall => sizeTokens.iconDecorativeXsmall;
  double get iconDecorativeSmall => sizeTokens.iconDecorativeSmall;
  double get iconDecorativeMedium => sizeTokens.iconDecorativeMedium;
  double get iconDecorativeLarge => sizeTokens.iconDecorativeLarge;
  double get iconDecorativeExtraLarge => sizeTokens.iconDecorativeXlarge;
  double get iconDecorativeExtraExtraLarge => sizeTokens.iconDecorative2xlarge;

  /// iconWithLabelSmall
  double get iconWithLabelSmallSizeExtraSmall =>
      sizeTokens.iconWithLabelSmallSizeXsmall;
  double get iconWithLabelSmallSizeSmall =>
      sizeTokens.iconWithLabelSmallSizeSmall;
  double get iconWithLabelSmallSizeMedium =>
      sizeTokens.iconWithLabelSmallSizeMedium;
  double get iconWithLabelSmallSizeLarge =>
      sizeTokens.iconWithLabelSmallSizeLarge;

  /// iconWithLabelMedium
  double get iconWithLabelMediumSizeExtraSmall =>
      sizeTokens.iconWithLabelMediumSizeXsmall;
  double get iconWithLabelMediumSizeSmall =>
      sizeTokens.iconWithLabelMediumSizeSmall;
  double get iconWithLabelMediumSizeMedium =>
      sizeTokens.iconWithLabelMediumSizeMedium;
  double get iconWithLabelMediumSizeLarge =>
      sizeTokens.iconWithLabelMediumSizeLarge;

  /// iconWithLabelLarge
  double get iconWithLabelLargeSizeExtraSmall =>
      sizeTokens.iconWithLabelLargeSizeXsmall;
  double get iconWithLabelLargeSizeSmall =>
      sizeTokens.iconWithLabelLargeSizeSmall;
  double get iconWithLabelLargeSizeMedium =>
      sizeTokens.iconWithLabelLargeSizeMedium;
  double get iconWithLabelLargeSizeLarge =>
      sizeTokens.iconWithLabelLargeSizeLarge;
  double get iconWithLabelLargeSizeExtraLarge =>
      sizeTokens.iconWithLabelLargeSizeXlarge;

  /// iconWithLabelExtraSmall
  double get iconWithLabelExtraLargeSizeSmall =>
      sizeTokens.iconWithLabelXlargeSizeSmall;
  double get iconWithLabelExtraLargeSizeMedium =>
      sizeTokens.iconWithLabelXlargeSizeMedium;
  double get iconWithLabelExtraLargeSizeLarge =>
      sizeTokens.iconWithLabelXlargeSizeLarge;
}
