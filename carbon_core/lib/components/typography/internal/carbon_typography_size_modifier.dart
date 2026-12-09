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

import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/typography/carbon_body_text.dart';
import 'package:carbon_core/components/typography/carbon_display_text.dart';
import 'package:carbon_core/components/typography/carbon_heading_text.dart';
import 'package:carbon_core/components/typography/carbon_label_text.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

class CarbonTypographySizeModifier {
  final BuildContext context;

  // Constructor that initializes the modifier with the current build context
  CarbonTypographySizeModifier(this.context);

  /// Returns the maximum width size for display text based on its size
  double getDisplayWidthMaxSize(CarbonDisplayTextSize size) {
    final sizeTokens = CarbonTheme.of(context).sizeScheme(context);

    switch (size) {
      case CarbonDisplayTextSize.large:
        return sizeTokens.maxWidthDisplayLarge;
      case CarbonDisplayTextSize.medium:
        return sizeTokens.maxWidthDisplayMedium;
      case CarbonDisplayTextSize.small:
        return sizeTokens.maxWidthDisplaySmall;
    }
  }

  /// Returns the maximum width size for heading text based on its size
  double getHeadingWidthMaxSize(CarbonHeadingTextSize size) {
    final sizeTokens = CarbonTheme.of(context).sizeScheme(context);

    switch (size) {
      case CarbonHeadingTextSize.xLarge:
        return sizeTokens.maxWidthHeadingExtraLarge;
      case CarbonHeadingTextSize.large:
        return sizeTokens.maxWidthHeadingLarge;
      case CarbonHeadingTextSize.medium:
        return sizeTokens.maxWidthHeadingMedium;
      case CarbonHeadingTextSize.small:
        return sizeTokens.maxWidthHeadingSmall;
    }
  }

  /// Returns the maximum width size for body text based on its size
  double getBodyWidthMaxSize(CarbonBodyTextSize size) {
    final sizeTokens = CarbonTheme.of(context).sizeScheme(context);

    switch (size) {
      case CarbonBodyTextSize.large:
        return sizeTokens.maxWidthBodyLarge;
      case CarbonBodyTextSize.medium:
        return sizeTokens.maxWidthBodyMedium;
      case CarbonBodyTextSize.small:
        return sizeTokens.maxWidthBodySmall;
    }
  }

  /// Returns the maximum width size for label text based on its size
  double getLabelWidthMaxSize(CarbonLabelTextSize size) {
    final sizeTokens = CarbonTheme.of(context).sizeScheme(context);

    switch (size) {
      case CarbonLabelTextSize.xLarge:
        return sizeTokens.maxWidthLabelXLarge;
      case CarbonLabelTextSize.large:
        return sizeTokens.maxWidthLabelLarge;
      case CarbonLabelTextSize.medium:
        return sizeTokens.maxWidthLabelMedium;
      case CarbonLabelTextSize.small:
        return sizeTokens.maxWidthLabelSmall;
    }
  }
}
