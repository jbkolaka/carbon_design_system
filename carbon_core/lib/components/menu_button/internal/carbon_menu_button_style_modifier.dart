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

import 'package:carbon_core/components/menu/carbon_menu.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:carbon_core/components/menu_button/carbon_menu_button.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonMenuButton].
class CarbonMenuButtonStyleModifier {
  static double getHeight(BuildContext context, CarbonMenuSize size) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).menu;
    return switch (size) {
      CarbonMenuSize.small => tokens.sizeItemHeightSmall,
      CarbonMenuSize.medium => tokens.sizeItemHeightMedium,
      CarbonMenuSize.large => tokens.sizeItemHeightLarge,
    };
  }

  static double getFontSize(CarbonMenuSize size) => switch (size) {
    CarbonMenuSize.small => 12.0,
    CarbonMenuSize.medium => 14.0,
    CarbonMenuSize.large => 16.0,
  };

  static double getHorizontalPadding(
    BuildContext context,
    CarbonMenuSize size,
  ) {
    final space = CarbonTheme.of(context).spaceScheme(context);
    final tokens = CarbonTheme.of(context).componentsTokens(context).menu;
    return switch (size) {
      CarbonMenuSize.small => space.fixedSmall,
      CarbonMenuSize.medium ||
      CarbonMenuSize.large => tokens.spacePaddingInline,
    };
  }

  static Color getBackgroundColor(
    BuildContext context, {
    required CarbonMenuButtonKind kind,
    required bool disabled,
    required bool isHovered,
    required bool isOpen,
  }) {
    final colors = CarbonTheme.of(context).colorScheme(context);
    if (disabled) {
      return kind == CarbonMenuButtonKind.ghost ||
              kind == CarbonMenuButtonKind.tertiary
          ? ColorRawTokens.transparent
          : colors.actionDisabled;
    }

    return switch (kind) {
      CarbonMenuButtonKind.primary =>
        isOpen
            ? colors.actionPressed
            : (isHovered ? colors.actionHover : colors.actionEnabled),
      CarbonMenuButtonKind.secondary =>
        isOpen
            ? colors.actionPressed
            : (isHovered
                  ? colors.actionSupportHover
                  : colors.actionSupportEnabled),
      CarbonMenuButtonKind.tertiary =>
        isOpen
            ? colors.actionEnabled
            : (isHovered
                  ? colors.actionEnabled.withValues(alpha: 0.15)
                  : ColorRawTokens.transparent),
      CarbonMenuButtonKind.ghost =>
        isOpen
            ? colors.actionSelected
            : (isHovered ? colors.layer01 : ColorRawTokens.transparent),
    };
  }

  static Color getContentColor(
    BuildContext context, {
    required CarbonMenuButtonKind kind,
    required bool disabled,
    required bool isOpen,
  }) {
    final colors = CarbonTheme.of(context).colorScheme(context);
    if (disabled) return colors.textDisabled;
    return switch (kind) {
      CarbonMenuButtonKind.primary ||
      CarbonMenuButtonKind.secondary => colors.textOnColor,
      CarbonMenuButtonKind.tertiary =>
        isOpen ? colors.textInverse : colors.actionEnabled,
      CarbonMenuButtonKind.ghost => colors.linkPrimary,
    };
  }

  static Border? getBorder(
    BuildContext context, {
    required CarbonMenuButtonKind kind,
    required bool disabled,
  }) {
    final colors = CarbonTheme.of(context).colorScheme(context);
    if (kind == CarbonMenuButtonKind.tertiary) {
      return Border.all(
        color: disabled ? colors.actionDisabled : colors.actionEnabled,
      );
    }
    return null;
  }

  static Color getSeparatorColor(
    BuildContext context, {
    required CarbonMenuButtonKind kind,
    required bool disabled,
  }) {
    final colors = CarbonTheme.of(context).colorScheme(context);
    if (disabled) return colors.borderSubtle01;
    return switch (kind) {
      CarbonMenuButtonKind.primary => colors.actionPressed,
      CarbonMenuButtonKind.secondary => colors.actionSupportFocus,
      CarbonMenuButtonKind.tertiary => colors.actionEnabled,
      CarbonMenuButtonKind.ghost => colors.borderSubtle01,
    };
  }
}
