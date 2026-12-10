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

import 'package:carbon_core/components/dropdown/carbon_dropdown.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonDropdown].
class CarbonDropdownStyleModifier {
  static double getFieldHeight(BuildContext context, CarbonDropdownSize size) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).dropdown;
    return switch (size) {
      CarbonDropdownSize.small => tokens.sizeHeightSmall,
      CarbonDropdownSize.medium => tokens.sizeHeightMedium,
      CarbonDropdownSize.large => tokens.sizeHeightLarge,
    };
  }

  static double getFontSize(CarbonDropdownSize size) => switch (size) {
    CarbonDropdownSize.small => 12.0,
    CarbonDropdownSize.medium => 14.0,
    CarbonDropdownSize.large => 16.0,
  };

  static Color getFieldBackground(
    BuildContext context, {
    required bool disabled,
    required bool isHovered,
  }) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).dropdown;
    if (disabled) return tokens.colorBg.withValues(alpha: 0.5);
    return isHovered ? tokens.colorBgHover : tokens.colorBg;
  }

  static Border getFieldBorder(
    BuildContext context, {
    required bool disabled,
    required bool isFocused,
    required bool isOpen,
    required bool isInvalid,
    required bool isWarn,
  }) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).dropdown;
    final colors = theme.colorScheme(context);
    if (disabled) {
      return Border(bottom: BorderSide(color: colors.borderMuted));
    }
    if (isInvalid) {
      return Border.all(color: tokens.colorBorderError, width: 2.0);
    }
    if (isWarn) {
      return Border.all(color: colors.supportWarning, width: 2.0);
    }
    if (isFocused || isOpen) {
      return Border.all(color: tokens.colorBorderFocus, width: 2.0);
    }
    return Border(
      bottom: BorderSide(
        color: tokens.colorBorder,
        width: tokens.borderWidth,
      ),
    );
  }
}
