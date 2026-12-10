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

import 'package:carbon_core/components/accordion/carbon_accordion.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonAccordion].
class CarbonAccordionStyleModifier {
  static double getHeaderHeight(
    BuildContext context,
    CarbonAccordionSize size,
  ) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).accordion;
    return switch (size) {
      CarbonAccordionSize.small => tokens.sizeHeaderSmall,
      CarbonAccordionSize.medium => tokens.sizeHeaderMedium,
      CarbonAccordionSize.large => tokens.sizeHeaderLarge,
    };
  }

  static EdgeInsets getHeaderPadding(BuildContext context) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).accordion;
    return EdgeInsets.symmetric(horizontal: tokens.spacePaddingInline);
  }

  static EdgeInsets getBodyPadding(
    BuildContext context,
    CarbonAccordionSize size,
  ) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).accordion;
    final bottom = size == CarbonAccordionSize.small
        ? tokens.spacePaddingBlockBottomExpandContainerSmall
        : tokens.spacePaddingBlockBottomExpandContainerDefault;
    return EdgeInsets.fromLTRB(
      tokens.spacePaddingInline,
      tokens.spacePaddingBlockTopExpandContainer,
      tokens.spacePaddingInline,
      bottom,
    );
  }

  static Color getBackgroundColor(BuildContext context) {
    return CarbonTheme.of(context).componentsTokens(context).accordion.colorBg;
  }

  static Color getBorderColor(BuildContext context) {
    return CarbonTheme.of(context)
        .componentsTokens(context)
        .accordion
        .colorBorder;
  }

  static Color getTextColor(BuildContext context, {required bool disabled}) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).accordion;
    return disabled ? tokens.colorTextDisabled : tokens.colorText;
  }

  static Color getIconColor(BuildContext context, {required bool disabled}) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).accordion;
    return disabled ? tokens.colorIconDisabled : tokens.colorIcon;
  }
}
