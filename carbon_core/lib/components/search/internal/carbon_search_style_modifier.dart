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

import 'package:carbon_core/components/search/carbon_search.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonSearch] and [CarbonExpandableSearch].
class CarbonSearchStyleModifier {
  static double getHeight(BuildContext context, CarbonSearchSize size) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).search;
    return switch (size) {
      CarbonSearchSize.small => tokens.sizeHeightSmall,
      CarbonSearchSize.medium => tokens.sizeHeightMedium,
      CarbonSearchSize.large => tokens.sizeHeightLarge,
    };
  }

  static double getSearchIconSize(CarbonSearchSize size) => switch (size) {
    CarbonSearchSize.small || CarbonSearchSize.medium => 16.0,
    CarbonSearchSize.large => 20.0,
  };

  static double getFontSize(CarbonSearchSize size) => switch (size) {
    CarbonSearchSize.small => 12.0,
    CarbonSearchSize.medium => 14.0,
    CarbonSearchSize.large => 16.0,
  };

  static double getHorizontalPadding(
    BuildContext context,
    CarbonSearchSize size,
  ) {
    final space = CarbonTheme.of(context).spaceScheme(context);
    final tokens = CarbonTheme.of(context).componentsTokens(context).search;
    return switch (size) {
      CarbonSearchSize.small => space.fixedExtraSmall,
      CarbonSearchSize.medium ||
      CarbonSearchSize.large => tokens.spacePaddingInline,
    };
  }

  static double getIconGap(BuildContext context, CarbonSearchSize size) {
    final space = CarbonTheme.of(context).spaceScheme(context);
    return switch (size) {
      CarbonSearchSize.small => space.fixedTwoExtraSmall,
      CarbonSearchSize.medium ||
      CarbonSearchSize.large => space.fixedExtraSmall,
    };
  }

  static Color getBackgroundColor(
    BuildContext context, {
    required bool disabled,
    required bool hovered,
  }) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).search;
    if (disabled) return tokens.colorBg.withValues(alpha: 0.5);
    return hovered ? theme.colorScheme(context).layer02 : tokens.colorBg;
  }

  static Border getBorder(
    BuildContext context, {
    required bool disabled,
    required bool focused,
  }) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).search;
    if (disabled) {
      return Border(
        bottom: BorderSide(color: theme.colorScheme(context).borderSubtle01),
      );
    }
    if (focused) {
      return Border.all(color: tokens.colorBorderFocus, width: 2.0);
    }
    return Border(bottom: BorderSide(color: tokens.colorBorder));
  }
}
