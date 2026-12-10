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
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_space_semantic_tokens.dart';

/// Responsive space token scheme for Carbon Flutter.
///
/// Provides dynamic access to all space tokens depending on the current window width size class (mobile/tablet).
/// Use [CarbonSpaceScheme.fromContext] to get an instance, then access any spacing token with the correct value for the device size.
///
/// Example:
/// ```dart
/// final spaceScheme = CarbonSpaceScheme.fromContext(context: context, spaceTokens: CarbonTheme.of(context).spaceTokens);
/// final padding = spaceScheme.scaledMedium;
/// ```
class CarbonSpaceScheme {
  /// The underlying semantic space tokens.
  final CarbonSpaceSemanticTokens spaceTokens;

  /// The current window width size class.
  final CarbonWindowWidthSizeClass sizeClass;

  CarbonSpaceScheme._({required this.spaceTokens, required this.sizeClass});

  /// Factory to create a responsive [CarbonSpaceScheme] from context and space tokens.
  factory CarbonSpaceScheme.fromContext({
    required BuildContext context,
    required CarbonSpaceSemanticTokens spaceTokens,
  }) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    return CarbonSpaceScheme._(
      spaceTokens: spaceTokens,
      sizeClass: sizeClass,
    );
  }

  /// Responsive tokens (mobile/tablet)
  double get scaledNone => CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: spaceTokens.scaledNoneMobile,
        tablet: spaceTokens.scaledNoneTablet,
      );
  double get scaledThreeExtraSmall => CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: spaceTokens.scaled3xsmallMobile,
        tablet: spaceTokens.scaled3xsmallTablet,
      );
  double get scaledTwoExtraSmall => CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: spaceTokens.scaled2xsmallMobile,
        tablet: spaceTokens.scaled2xsmallTablet,
      );
  double get scaledExtraSmall => CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: spaceTokens.scaledXsmallMobile,
        tablet: spaceTokens.scaledXsmallTablet,
      );

  double get scaledSmall => CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: spaceTokens.scaledSmallMobile,
        tablet: spaceTokens.scaledSmallTablet,
      );
  double get scaledMedium => CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: spaceTokens.scaledMediumMobile,
        tablet: spaceTokens.scaledMediumTablet,
      );
  double get scaledLarge => CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: spaceTokens.scaledLargeMobile,
        tablet: spaceTokens.scaledLargeTablet,
      );
  double get scaledExtraLarge => CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: spaceTokens.scaledXlargeMobile,
        tablet: spaceTokens.scaledXlargeTablet,
      );
  double get scaledTwoExtraLarge => CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: spaceTokens.scaled2xlargeMobile,
        tablet: spaceTokens.scaled2xlargeTablet,
      );
  double get scaledThreeExtraLarge => CarbonWindowSizeClassUtil.selectMobileTablet(
        sizeClass: sizeClass,
        mobile: spaceTokens.scaled3xlargeMobile,
        tablet: spaceTokens.scaled3xlargeTablet,
      );

  /// Non-responsive tokens (direct mapping)
  double get fixedNone => spaceTokens.fixedNone;
  double get fixedThreeExtraSmall => spaceTokens.fixed3xsmall;
  double get fixedTwoExtraSmall => spaceTokens.fixed2xsmall;
  double get fixedExtraSmall => spaceTokens.fixedXsmall;
  double get fixedSmall => spaceTokens.fixedSmall;
  double get fixedMedium => spaceTokens.fixedMedium;
  double get fixedLarge => spaceTokens.fixedLarge;
  double get fixedExtraLarge => spaceTokens.fixedXlarge;
  double get fixedTwoExtraLarge => spaceTokens.fixed2xlarge;
  double get fixedThreeExtraLarge => spaceTokens.fixed3xlarge;
  double get fixedFourExtraLarge => spaceTokens.fixed4xlarge;
  double get fixedFiveExtraLarge => spaceTokens.fixed5xlarge;
  double get paddingInlineNone => spaceTokens.paddingInlineNone;
  double get paddingInlineFourExtraSmall => spaceTokens.paddingInline4xsmall;
  double get paddingInlineThreeExtraSmall => spaceTokens.paddingInline3xsmall;
  double get paddingInlineTwoExtraSmall => spaceTokens.paddingInline2xsmall;
  double get paddingInlineExtraSmall => spaceTokens.paddingInlineXsmall;
  double get paddingInlineSmall => spaceTokens.paddingInlineSmall;
  double get paddingInlineMedium => spaceTokens.paddingInlineMedium;
  double get paddingInlineLarge => spaceTokens.paddingInlineLarge;
  double get paddingInlineExtraLarge => spaceTokens.paddingInlineXlarge;
  double get paddingInlineTwoExtraLarge => spaceTokens.paddingInline2xlarge;
  double get paddingInlineThreeExtraLarge => spaceTokens.paddingInline3xlarge;
  double get paddingInlineFourExtraLarge => spaceTokens.paddingInline4xlarge;
  double get paddingBlockNone => spaceTokens.paddingBlockNone;
  double get paddingBlockThreeExtraSmall => spaceTokens.paddingBlock3xsmall;
  double get paddingBlockTwoExtraSmall => spaceTokens.paddingBlock2xsmall;
  double get paddingBlockExtraSmall => spaceTokens.paddingBlockXsmall;
  double get paddingBlockSmall => spaceTokens.paddingBlockSmall;
  double get paddingBlockMedium => spaceTokens.paddingBlockMedium;
  double get paddingBlockLarge => spaceTokens.paddingBlockLarge;
  double get paddingBlockExtraLarge => spaceTokens.paddingBlockXlarge;
  double get paddingBlockTwoExtraLarge => spaceTokens.paddingBlock2xlarge;
  double get paddingBlockThreeExtraLarge => spaceTokens.paddingBlock3xlarge;
  double get paddingBlockFourExtraLarge => spaceTokens.paddingBlock4xlarge;
  double get insetNone => spaceTokens.insetNone;
  double get insetFourExtraSmall => spaceTokens.inset4xsmall;
  double get insetThreeExtraSmall => spaceTokens.inset3xsmall;
  double get insetTwoExtraSmall => spaceTokens.inset2xsmall;
  double get insetExtraSmall => spaceTokens.insetXsmall;
  double get insetSmall => spaceTokens.insetSmall;
  double get insetMedium => spaceTokens.insetMedium;
  double get insetLarge => spaceTokens.insetLarge;
  double get insetExtraLarger => spaceTokens.insetXlarge;
  double get insetTwoExtraLarge => spaceTokens.inset2xlarge;
  double get insetThreeExtraLarge => spaceTokens.inset3xlarge;
  double get columnGapNone => spaceTokens.columnGapNone;
  double get columnGapThreeExtraSmall => spaceTokens.columnGap3xsmall;
  double get columnGapTwoExtraSmall => spaceTokens.columnGap2xsmall;
  double get columnGapExtraSmall => spaceTokens.columnGapXsmall;
  double get columnGapSmall => spaceTokens.columnGapSmall;
  double get columnGapMedium => spaceTokens.columnGapMedium;
  double get columnGapLarge => spaceTokens.columnGapLarge;
  double get columnGapExtraLarge => spaceTokens.columnGapXlarge;
  double get columnGapTwoExtraLarge => spaceTokens.columnGap2xlarge;
  double get rowGapNone => spaceTokens.rowGapNone;
  double get rowGapThreeExtraSmall => spaceTokens.rowGap3xsmall;
  double get rowGapTwoExtraSmall => spaceTokens.rowGap2xsmall;
  double get rowGapExtraSmall => spaceTokens.rowGapXsmall;
  double get rowGapSmall => spaceTokens.rowGapSmall;
  double get rowGapMedium => spaceTokens.rowGapMedium;
  double get rowGapLarge => spaceTokens.rowGapLarge;
}
