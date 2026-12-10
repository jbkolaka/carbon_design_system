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

/// {@category Modal}
library;

import 'dart:math' as math;
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';

import 'package:carbon_core/components/modal/internal/carbon_modal_style_modifier.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Modal width variants.
enum CarbonModalSize { small, medium, large }

/// Visual style of a modal action button.
enum CarbonModalActionKind { primary, secondary, danger }

/// An action displayed in the [CarbonModal] footer.
class CarbonModalAction {
  const CarbonModalAction({
    required this.label,
    this.onPressed,
    this.kind = CarbonModalActionKind.secondary,
    this.dismissOnPressed = true,
    this.enabled = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final CarbonModalActionKind kind;
  final bool dismissOnPressed;
  final bool enabled;
}

/// Opens a themed [CarbonModal] using Flutter's accessible dialog route.
Future<T?> showCarbonModal<T>(
  BuildContext context, {
  required String title,
  required Widget body,
  String? description,
  List<CarbonModalAction> actions = const <CarbonModalAction>[],
  CarbonModalSize size = CarbonModalSize.medium,
  bool barrierDismissible = true,
  bool showCloseButton = true,
  VoidCallback? onClose,
}) {
  final tokens = CarbonTheme.of(context).componentsTokens(context).modal;
  return showDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    barrierColor: tokens.colorOverlay,
    builder: (_) => CarbonModal(
      title: title,
      body: body,
      description: description,
      actions: actions,
      size: size,
      barrierDismissible: barrierDismissible,
      showCloseButton: showCloseButton,
      onClose: onClose,
    ),
  );
}

/// Carbon modal dialog surface.
class CarbonModal extends StatelessWidget {
  const CarbonModal({
    super.key,
    required this.title,
    required this.body,
    this.description,
    this.actions = const <CarbonModalAction>[],
    this.size = CarbonModalSize.medium,
    this.barrierDismissible = true,
    this.showCloseButton = true,
    this.onClose,
  });

  final String title;
  final Widget body;
  final String? description;
  final List<CarbonModalAction> actions;
  final CarbonModalSize size;
  final bool barrierDismissible;
  final bool showCloseButton;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).modal;
    final space = theme.spaceScheme(context);
    final viewport = MediaQuery.sizeOf(context);
    final availableWidth =
        math.max(0.0, viewport.width - space.fixedExtraLarge).toDouble();
    final availableHeight =
        math.max(0.0, viewport.height - space.fixedExtraLarge).toDouble();

    return Dialog(
      insetPadding: EdgeInsets.all(tokens.spacePadding),
      backgroundColor: tokens.colorBg,
      surfaceTintColor: ColorRawTokens.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(tokens.borderRadius),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: math
              .min(
                CarbonModalStyleModifier.getWidth(context, size),
                availableWidth,
              )
              .toDouble(),
          maxHeight: availableHeight,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(context),
            Flexible(
              fit: FlexFit.loose,
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  left: tokens.spacePadding,
                  right: tokens.spacePadding,
                  bottom: tokens.spacePadding * 2,
                ),
                child: body,
              ),
            ),
            if (actions.isNotEmpty) _buildFooter(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).modal;
    final space = theme.spaceScheme(context);

    return Padding(
      padding: EdgeInsets.only(
        left: tokens.spacePadding,
        top: tokens.spacePadding,
        right: tokens.spacePadding,
        bottom: tokens.spacePadding,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.typographyTokens
                      .typeHeadingMedium(context)
                      .copyWith(color: tokens.colorText),
                ),
                if (description != null) ...[
                  SizedBox(height: space.fixedExtraSmall),
                  Text(
                    description!,
                    style: theme.typographyTokens
                        .typeBodyDefaultMedium(context)
                        .copyWith(color: tokens.colorTextSecondary),
                  ),
                ],
              ],
            ),
          ),
          if (showCloseButton)
            IconButton(
              tooltip: 'Close dialog',
              onPressed: () {
                onClose?.call();
                Navigator.of(context).maybePop();
              },
              icon: const Icon(Icons.close),
              color: tokens.colorIcon,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(width: 40, height: 40),
            ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).modal;
    final space = theme.spaceScheme(context);

    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: tokens.colorBorder)),
      ),
      padding: EdgeInsets.all(tokens.spacePadding),
      child: Wrap(
        alignment: WrapAlignment.end,
        spacing: space.fixedExtraSmall,
        runSpacing: space.fixedExtraSmall,
        children: [
          for (final action in actions) _buildAction(context, action),
        ],
      ),
    );
  }

  Widget _buildAction(BuildContext context, CarbonModalAction action) {
    final theme = CarbonTheme.of(context);
    final colors = theme.colorScheme(context);
    final space = theme.spaceScheme(context);
    final background = CarbonModalStyleModifier.getActionBackground(
      context,
      action.kind,
      enabled: action.enabled,
    );
    final foreground = CarbonModalStyleModifier.getActionForeground(
      context,
      action.kind,
      enabled: action.enabled,
    );

    return Semantics(
      button: true,
      enabled: action.enabled,
      label: action.label,
      child: Material(
        color: background,
        child: InkWell(
          onTap: action.enabled
              ? () {
                  action.onPressed?.call();
                  if (action.dismissOnPressed && context.mounted) {
                    Navigator.of(context).maybePop();
                  }
                }
              : null,
          focusColor: colors.focus,
          hoverColor: colors.actionHover,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 80, minHeight: 48),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: space.fixedMedium,
                vertical: space.fixedSmall,
              ),
              child: Center(
                child: Text(
                  action.label,
                  style: theme.typographyTokens
                      .typeBodyStrongMedium(context)
                      .copyWith(color: foreground),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
