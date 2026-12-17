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

/// {@category Notification}
library;

import 'package:carbon_core/components/notification/carbon_notification.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:carbon_core/components/notification/internal/carbon_notification_style_modifier.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// A ghost action button inside a [CarbonNotification].
class CarbonNotificationActionButton extends StatefulWidget {
  const CarbonNotificationActionButton({
    super.key,
    required this.child,
    required this.onTap,
    this.width,
    this.height,
  });

  final Widget child;
  final VoidCallback onTap;
  final double? width;
  final double? height;

  @override
  State<CarbonNotificationActionButton> createState() =>
      _CarbonNotificationActionButtonState();
}

class _CarbonNotificationActionButtonState
    extends State<CarbonNotificationActionButton> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).notification;
    final contrast =
        CarbonNotification.contrastOf(context) ??
        CarbonNotificationContrast.low;
    final textColor = CarbonNotificationStyleModifier.getTextColor(
      context,
      contrast,
    );
    final bgColor = _focused
        ? (contrast == CarbonNotificationContrast.high
              ? theme.colorScheme(context).bgInverseLow
              : theme.colorScheme(context).layer02)
        : ColorRawTokens.transparent;

    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => setState(() => _focused = true),
      onTapUp: (_) => setState(() => _focused = false),
      onTapCancel: () => setState(() => _focused = false),
      child: DefaultTextStyle(
        style: theme.typographyTokens
            .typeBodyDefaultMedium(context)
            .copyWith(color: textColor),
        child: AnimatedContainer(
          duration:
              (MediaQuery.disableAnimationsOf(context) ||
                  View.of(context)
                      .platformDispatcher
                      .accessibilityFeatures
                      .reduceMotion)
              ? Duration.zero
              : motion.durationFast02,
          curve: motion.motion(
            motion.EasingName.standard,
            motion.EasingMode.productive,
          ),
          height: widget.height,
          width: widget.width,
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: tokens.spacePadding),
          color: bgColor,
          child: widget.child,
        ),
      ),
    );
  }
}
