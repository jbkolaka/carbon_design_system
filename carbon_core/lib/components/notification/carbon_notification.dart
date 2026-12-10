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

import 'package:carbon_core/components/notification/carbon_notification_action_button.dart';
import 'package:carbon_core/components/notification/internal/carbon_notification_style_modifier.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// Semantic severity kind for [CarbonNotification].
enum CarbonNotificationKind { error, info, success, warning }

/// Layout variant for [CarbonNotification].
enum CarbonNotificationType { inline, toast }

/// Contrast variant for [CarbonNotification].
enum CarbonNotificationContrast { high, low }

/// Inherited contrast scope exposed to [CarbonNotificationActionButton].
class _CarbonNotificationContrastScope extends InheritedWidget {
  const _CarbonNotificationContrastScope({
    required this.contrast,
    required super.child,
  });

  final CarbonNotificationContrast contrast;

  @override
  bool updateShouldNotify(
    covariant _CarbonNotificationContrastScope oldWidget,
  ) => oldWidget.contrast != contrast;
}

/// Notifications communicate timely messages to the user in inline or toast form.
class CarbonNotification extends StatefulWidget {
  const CarbonNotification.toast({
    super.key,
    required this.title,
    required this.subtitle,
    this.caption,
    this.hideCloseButton = false,
    this.kind = CarbonNotificationKind.info,
    this.contrast = CarbonNotificationContrast.low,
    this.onCloseButtonTap,
    this.onClose,
    this.timeout,
  }) : actions = null,
       _type = CarbonNotificationType.toast,
       assert(
         (timeout == null && onClose == null) ||
             (timeout != null && onClose != null),
       ),
       assert(
         (hideCloseButton && onCloseButtonTap == null) ||
             (!hideCloseButton && onCloseButtonTap != null),
       );

  const CarbonNotification.inline({
    super.key,
    required this.title,
    required this.subtitle,
    this.hideCloseButton = false,
    this.kind = CarbonNotificationKind.info,
    this.contrast = CarbonNotificationContrast.low,
    this.onCloseButtonTap,
    this.onClose,
    this.timeout,
    this.actions,
  }) : caption = null,
       _type = CarbonNotificationType.inline,
       assert(
         (timeout == null && onClose == null) ||
             (timeout != null && onClose != null),
       ),
       assert(
         (hideCloseButton && onCloseButtonTap == null) ||
             (!hideCloseButton && onCloseButtonTap != null),
       );

  final Widget title;
  final Widget subtitle;
  final Widget? caption;
  final bool hideCloseButton;
  final CarbonNotificationKind kind;
  final CarbonNotificationContrast contrast;
  final VoidCallback? onCloseButtonTap;
  final VoidCallback? onClose;
  final int? timeout;
  final List<CarbonNotificationActionButton>? actions;
  final CarbonNotificationType _type;

  static CarbonNotificationContrast? contrastOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<_CarbonNotificationContrastScope>()
        ?.contrast;
  }

  @override
  State<CarbonNotification> createState() => _CarbonNotificationState();
}

class _CarbonNotificationState extends State<CarbonNotification> {
  @override
  void initState() {
    super.initState();
    if (widget.timeout != null) {
      Future.delayed(Duration(milliseconds: widget.timeout!), () {
        if (mounted) widget.onClose?.call();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).notification;
    final size = theme.sizeScheme(context);
    final bgColor = CarbonNotificationStyleModifier.getBackgroundColor(
      context,
      widget.contrast,
    );
    final textColor = CarbonNotificationStyleModifier.getTextColor(
      context,
      widget.contrast,
    );
    final kindAsset = CarbonNotificationStyleModifier.getKindIconAsset(
      widget.kind,
    );

    final leadingIcon = Padding(
      padding: EdgeInsets.all(tokens.spacePadding),
      child: SvgPicture.asset(
        kindAsset,
        package: 'carbon_core',
        height: tokens.sizeIcon,
        width: tokens.sizeIcon,
        colorFilter: ColorFilter.mode(textColor, BlendMode.srcIn),
      ),
    );

    final closeButton = !widget.hideCloseButton
        ? CarbonNotificationActionButton(
            onTap: widget.onCloseButtonTap!,
            width: size.sizeTokens.minInteractiveAreaDefault,
            height: size.sizeTokens.minInteractiveAreaDefault,
            child: SvgPicture.asset(
              'assets/icons/16/close--filled.svg',
              package: 'carbon_core',
              height: tokens.sizeIcon,
              colorFilter: ColorFilter.mode(textColor, BlendMode.srcIn),
            ),
          )
        : null;

    if (widget._type == CarbonNotificationType.inline) {
      return _CarbonNotificationContrastScope(
        contrast: widget.contrast,
        child: Container(
          decoration: BoxDecoration(
            color: bgColor,
            border: CarbonNotificationStyleModifier.getInlineBorder(
              context,
              widget.contrast,
              widget.kind,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              leadingIcon,
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: tokens.spacePadding),
                  child: Wrap(
                    children: [
                      DefaultTextStyle(
                        style: theme.typographyTokens
                            .typeBodyStrongMedium(context)
                            .copyWith(color: textColor),
                        child: widget.title,
                      ),
                      SizedBox(width: tokens.spaceGap),
                      DefaultTextStyle(
                        style: theme.typographyTokens
                            .typeBodyDefaultMedium(context)
                            .copyWith(color: textColor),
                        child: widget.subtitle,
                      ),
                    ],
                  ),
                ),
              ),
              if (widget.actions != null && widget.actions!.isNotEmpty) ...[
                SizedBox(width: tokens.spaceGap),
                SizedBox(
                  height: size.sizeTokens.minInteractiveAreaDefault,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: theme.spaceScheme(context).fixedExtraSmall,
                    ),
                    child: IntrinsicHeight(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          for (var i = 0; i < widget.actions!.length; i++) ...[
                            if (i > 0) SizedBox(width: tokens.spaceGap),
                            widget.actions![i],
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: tokens.spaceGap),
              ],
              ?closeButton,
            ],
          ),
        ),
      );
    }

    return _CarbonNotificationContrastScope(
      contrast: widget.contrast,
      child: Container(
        width: 288,
        decoration: BoxDecoration(
          color: bgColor,
          border: CarbonNotificationStyleModifier.getToastBorder(
            context,
            widget.kind,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            leadingIcon,
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 14.5, bottom: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: DefaultTextStyle(
                        style: theme.typographyTokens
                            .typeBodyStrongMedium(context)
                            .copyWith(color: textColor),
                        child: widget.title,
                      ),
                    ),
                    Flexible(
                      child: DefaultTextStyle(
                        style: theme.typographyTokens
                            .typeBodyDefaultMedium(context)
                            .copyWith(color: textColor),
                        child: widget.subtitle,
                      ),
                    ),
                    if (widget.caption != null) ...[
                      SizedBox(height: tokens.spaceGap),
                      DefaultTextStyle(
                        style: theme.typographyTokens
                            .typeBodyDefaultMedium(context)
                            .copyWith(color: textColor),
                        child: widget.caption!,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            SizedBox(width: tokens.spaceGap),
            ?closeButton,
          ],
        ),
      ),
    );
  }
}
