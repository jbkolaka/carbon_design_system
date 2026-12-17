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

/// {@category AI Label}
library;

import 'package:carbon_core/components/ai_label/carbon_ai_agent_icon.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:carbon_core/components/ai_label/internal/carbon_ai_label_style_modifier.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Visual style of a [CarbonAiLabel].
enum CarbonAiLabelKind { standard, inline }

/// Sizing options for a [CarbonAiLabel].
enum CarbonAiLabelSize { xs, sm, md, lg, xl }

/// Carbon AI Label with an optional expandable information panel.
class CarbonAiLabel extends StatefulWidget {
  const CarbonAiLabel({
    super.key,
    this.label = 'AI',
    this.accessibilityLabel = 'Show AI information',
    this.kind = CarbonAiLabelKind.standard,
    this.size = CarbonAiLabelSize.md,
    this.content,
    this.actions,
    this.initiallyOpen = false,
    this.isReverted = false,
    this.revertLabel = 'Revert to AI input',
    this.onRevert,
    this.onOpenChanged,
  });

  final String label;
  final String accessibilityLabel;
  final CarbonAiLabelKind kind;
  final CarbonAiLabelSize size;
  final Widget? content;
  final Widget? actions;
  final bool initiallyOpen;
  final bool isReverted;
  final String revertLabel;
  final VoidCallback? onRevert;
  final ValueChanged<bool>? onOpenChanged;

  @override
  State<CarbonAiLabel> createState() => _CarbonAiLabelState();
}

class _CarbonAiLabelState extends State<CarbonAiLabel> {
  late bool _isOpen = widget.initiallyOpen;

  @override
  void didUpdateWidget(covariant CarbonAiLabel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initiallyOpen != widget.initiallyOpen) {
      _isOpen = widget.initiallyOpen;
    }
  }

  void _toggle() {
    setState(() => _isOpen = !_isOpen);
    widget.onOpenChanged?.call(_isOpen);
  }

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).aiLabel;
    final contentColor = CarbonAiLabelStyleModifier.getContentColor(
      context,
      widget.kind,
    );

    return Semantics(
      container: true,
      label: widget.accessibilityLabel,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Material(
            color: ColorRawTokens.transparent,
            child: InkWell(
              onTap: _toggle,
              borderRadius: BorderRadius.circular(tokens.borderRadius),
              child: Container(
                padding: CarbonAiLabelStyleModifier.getButtonPadding(
                  context,
                  widget.size,
                ),
                decoration: CarbonAiLabelStyleModifier.getBadgeDecoration(
                  context,
                  widget.kind,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CarbonAiAgentIcon(
                      size: tokens.sizeIcon,
                      color: contentColor,
                    ),
                    SizedBox(width: tokens.spaceColumnGap),
                    Text(
                      widget.label,
                      style: theme.typographyTokens
                          .typeLabelStrongMedium(context)
                          .copyWith(
                            color: contentColor,
                            fontSize: CarbonAiLabelStyleModifier.getFontSize(
                              widget.size,
                            ),
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (widget.content != null || widget.actions != null)
            AnimatedSize(
              duration:
                  (MediaQuery.disableAnimationsOf(context) ||
                      View.of(context)
                          .platformDispatcher
                          .accessibilityFeatures
                          .reduceMotion)
                  ? Duration.zero
                  : motion.durationModerate01,
              curve: motion.motion(
                motion.EasingName.entrance,
                motion.EasingMode.productive,
              ),
              alignment: Alignment.topLeft,
              child: _isOpen
                  ? Container(
                      constraints: BoxConstraints(
                        maxWidth: tokens.sizePanelMaxWidth,
                      ),
                      margin: EdgeInsets.only(top: tokens.spaceColumnGap * 2),
                      padding: EdgeInsets.all(tokens.spacePaddingPanel),
                      decoration: BoxDecoration(
                        color: tokens.colorPanelBg,
                        border: Border.all(color: tokens.colorPanelBorder),
                        borderRadius: BorderRadius.circular(
                          tokens.borderRadius,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (widget.content != null)
                            DefaultTextStyle(
                              style: theme.typographyTokens
                                  .typeBodyDefaultMedium(context)
                                  .copyWith(color: tokens.colorTextInline),
                              child: widget.content!,
                            ),
                          if (widget.actions != null) ...[
                            if (widget.content != null)
                              SizedBox(height: tokens.spaceRowGap),
                            widget.actions!,
                          ],
                          if (widget.isReverted && widget.onRevert != null) ...[
                            SizedBox(height: tokens.spaceRowGap),
                            TextButton(
                              onPressed: widget.onRevert,
                              child: Text(widget.revertLabel),
                            ),
                          ],
                        ],
                      ),
                    )
                  : SizedBox(width: tokens.sizePanelMaxWidth),
            ),
        ],
      ),
    );
  }
}
