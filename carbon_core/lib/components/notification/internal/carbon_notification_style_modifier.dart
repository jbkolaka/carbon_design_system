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

import 'package:carbon_core/components/notification/carbon_notification.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonNotification] and [CarbonNotificationActionButton].
class CarbonNotificationStyleModifier {
  static Color getBackgroundColor(
    BuildContext context,
    CarbonNotificationContrast contrast,
  ) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .notification;
    return contrast == CarbonNotificationContrast.high
        ? tokens.colorBgHighContrast
        : tokens.colorBgLowContrast;
  }

  static Color getTextColor(
    BuildContext context,
    CarbonNotificationContrast contrast,
  ) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .notification;
    return contrast == CarbonNotificationContrast.high
        ? tokens.colorTextHighContrast
        : tokens.colorTextLowContrast;
  }

  static Color getKindColor(BuildContext context, CarbonNotificationKind kind) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .notification;
    return switch (kind) {
      CarbonNotificationKind.error => tokens.colorErrorBorder,
      CarbonNotificationKind.info => tokens.colorInfoBorder,
      CarbonNotificationKind.success => tokens.colorSuccessBorder,
      CarbonNotificationKind.warning => tokens.colorWarningBorder,
    };
  }

  static Border getToastBorder(
    BuildContext context,
    CarbonNotificationKind kind,
  ) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .notification;
    return Border(
      left: BorderSide(
        width: tokens.borderWidth,
        color: getKindColor(context, kind),
      ),
    );
  }

  static Border getInlineBorder(
    BuildContext context,
    CarbonNotificationContrast contrast,
    CarbonNotificationKind kind,
  ) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .notification;
    final accent = getKindColor(context, kind);
    if (contrast == CarbonNotificationContrast.high) {
      return Border(
        left: BorderSide(width: tokens.borderWidth, color: accent),
      );
    }
    return Border(
      left: BorderSide(width: tokens.borderWidth, color: accent),
      right: BorderSide(width: tokens.borderWidth, color: accent),
      top: BorderSide(width: tokens.borderWidth, color: accent),
      bottom: BorderSide(width: tokens.borderWidth, color: accent),
    );
  }

  static String getKindIconAsset(CarbonNotificationKind kind) {
    return switch (kind) {
      CarbonNotificationKind.error => 'assets/icons/16/error--filled.svg',
      CarbonNotificationKind.info => 'assets/icons/16/information.svg',
      CarbonNotificationKind.success => 'assets/icons/16/checkmark--filled.svg',
      CarbonNotificationKind.warning => 'assets/icons/16/warning--filled.svg',
    };
  }
}
