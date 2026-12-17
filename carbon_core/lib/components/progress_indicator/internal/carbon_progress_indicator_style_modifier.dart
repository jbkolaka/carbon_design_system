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
/// @nodoc
library;

import 'dart:math' as math;

import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';

import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/progress_indicator/carbon_progress_indicator.dart';
import 'package:carbon_theme_contract/config/carbon_theme_config_model.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Class used to apply style modifications to progress indicators.
class CarbonProgressIndicatorStyleModifier {
  final BuildContext context;

  /// Constructor that takes the build context.
  CarbonProgressIndicatorStyleModifier(this.context);

  /// Gets the border radius for a progress indicator based on the theme configuration.
  BorderRadius getBorderRadius() {
    return BorderRadius.circular(getDoubleBorderRadius());
  }

  /// Retrieves the border radius value depending on whether rounded corners are enabled.
  double getDoubleBorderRadius() {
    final progressIndicatorTokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .progressIndicator;
    final progressIndicatorRounded =
        CarbonThemeConfigModel.of(context)?.progressIndicator?.rounded ?? false;
    switch (progressIndicatorRounded) {
      case true:
        return progressIndicatorTokens.borderRadiusRounded;
      case false:
        return progressIndicatorTokens.borderRadiusDefault;
    }
  }

  /// Computes the gap size for the progress indicator based on the specified size type.
  ///
  /// For the default size with [StrokeCap.butt], it converts a 10-degree angle into a
  /// distance on the circle. For [StrokeCap.round], it returns a fixed value per size.
  double computeGapSize(CarbonProgressIndicatorGapSize gapSizeType) {
    final strokeCap = getStrokeCap(gapSizeType);

    if (strokeCap == StrokeCap.butt) {
      return gapSizeType == CarbonProgressIndicatorGapSize.defaultSize
          ? 1 / 360 * math.pi
          : 0;
    }

    return switch (gapSizeType) {
      CarbonProgressIndicatorGapSize.defaultSize => 4,
      CarbonProgressIndicatorGapSize.small => 1,
    };
  }

  /// Returns the gap size for a linear progress indicator.
  /// - defaultSize: 4.0 dp (M3 default, matching Android).
  /// - small: 1.0 dp (smaller but visible).
  double linearGapSize(CarbonProgressIndicatorGapSize gapSizeType) {
    return gapSizeType == CarbonProgressIndicatorGapSize.defaultSize
        ? 4.0
        : 1.0;
  }

  /// Determines the stroke cap style based on the border radius and gap size.
  StrokeCap getStrokeCap(CarbonProgressIndicatorGapSize gapSizeType) {
    final radius = getDoubleBorderRadius();

    return radius > 0.0 ? StrokeCap.round : StrokeCap.butt;
  }

  /// Gets the track color for the progress indicator.
  ///
  /// Returns the theme's content track color if `track` is true; otherwise, transparent.
  Color getTrackColor(bool track) {
    final trackColor = CarbonTheme.of(context)
        .componentsTokens(context)
        .progressIndicatorMono
        .colorContentTrack;
    return track ? trackColor : ColorRawTokens.transparent;
  }
}
