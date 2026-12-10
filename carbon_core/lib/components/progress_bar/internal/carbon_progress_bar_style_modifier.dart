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

/// @nodoc
library;

import 'package:carbon_core/components/progress_bar/carbon_progress_bar.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonProgressBar].
class CarbonProgressBarStyleModifier {
  static final Duration fillAnimationDuration = motion.durationModerate01;
  static const Duration indeterminateCycleDuration = Duration(
    milliseconds: 1400,
  );

  static double getTrackHeight(
    BuildContext context,
    CarbonProgressBarSize size,
  ) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .progressBar;
    return size == CarbonProgressBarSize.small
        ? tokens.sizeHeightSmall
        : tokens.sizeHeightBig;
  }

  static Color getTrackColor(BuildContext context) {
    return CarbonTheme.of(context)
        .componentsTokens(context)
        .progressBar
        .colorTrack;
  }

  static Color getBarColor(
    BuildContext context,
    CarbonProgressBarStatus status,
  ) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .progressBar;
    return switch (status) {
      CarbonProgressBarStatus.active => tokens.colorBarActive,
      CarbonProgressBarStatus.finished => tokens.colorBarFinished,
      CarbonProgressBarStatus.error => tokens.colorBarError,
    };
  }

  static Color getHelperColor(
    BuildContext context,
    CarbonProgressBarStatus status,
  ) {
    final theme = CarbonTheme.of(context);
    if (status == CarbonProgressBarStatus.error) {
      return theme.colorScheme(context).textError;
    }
    return theme.componentsTokens(context).progressBar.colorTextHelper;
  }
}
