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
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:carbon_accessibility_plugin/carbon_accessibility_plugin.dart';
import 'package:carbon_core/components/common/CarbonBorder.dart';
import 'package:carbon_core/components/common/carbon_icon.dart';
import 'package:carbon_core/components/control/internal/controller/carbon_interaction_state_controller.dart';
import 'package:carbon_core/components/control/internal/interaction/carbon_inherited_interaction_model.dart';
import 'package:carbon_core/components/control/internal/modifier/carbon_control_background_modifier.dart';
import 'package:carbon_core/components/control/internal/modifier/carbon_control_border_modifier.dart';
import 'package:carbon_core/components/control/internal/modifier/carbon_control_indicator.dart';
import 'package:carbon_core/components/control/internal/modifier/carbon_control_text_modifier.dart';
import 'package:carbon_core/components/control/internal/modifier/carbon_control_tick_modifier.dart';
import 'package:carbon_core/components/control/internal/carbon_control_state.dart';
import 'package:carbon_core/components/divider/carbon_divider.dart';
import 'package:carbon_core/components/skeleton/internal/carbon_skeleton_layout.dart';
import 'package:carbon_core/components/utilities/app_assets.dart';
import 'package:carbon_core/components/utilities/markdown_span_builder.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_listItem_tokens.dart';

enum CarbonControlItemType { switchButton, checkbox, radio }

/// Refactor of controls for [Checkbox], [Switch], and [RadioButton].
/// This implementation provides a customizable control item with properties such as text, icon, and interaction states.
/// It manages its own interaction state and can respond to tap events if not in read-only mode.
class CarbonControlItem extends StatefulWidget {
  final String text;
  final String? description;
  final CarbonIcon? icon;
  final bool divider;
  final bool outlined;
  final bool selected;
  final bool reversed;
  final bool readOnly;
  final bool error;
  final String? errorText;
  final String errorComponentName;
  final CarbonControlItemType componentType;
  final Widget Function() indicator;
  final String? extraLabelText;
  final bool constrainedMaxWidth;

  final VoidCallback? onTap;

  /// Controls the horizontal layout of the item.
  ///
  /// When `true` (default), the item spans the full width of the screen or container.
  /// When `false`, it is adapted for use within constrained layouts or containers
  /// with their own padding.
  final bool edgeToEdge;

  /// Whether to display the control item's skeleton.
  final bool skeleton;

  const CarbonControlItem({
    super.key,
    required this.text,
    required this.errorComponentName,
    required this.componentType,
    required this.indicator,
    this.description,
    this.icon,
    this.divider = false,
    this.outlined = false,
    this.selected = false,
    this.reversed = true,
    this.readOnly = false,
    this.error = false,
    this.errorText,
    this.extraLabelText,
    this.constrainedMaxWidth = false,
    this.onTap,
    this.edgeToEdge = true,
    this.skeleton = false,
  });

  @override
  CarbonControlItemState createState() => CarbonControlItemState();
}

class CarbonControlItemState extends State<CarbonControlItem> {
  // Create an instance of the state controller to manage interaction changes
  final CarbonInteractionStateController interactionState =
      CarbonInteractionStateController();
  bool _isHighContrast = false;

  @override
  void initState() {
    super.initState();
    // Add a listener to rebuild the widget on every state change
    interactionState.addListener(_onInteractionChanged);
  }

  @override
  void didUpdateWidget(covariant CarbonControlItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.readOnly != widget.readOnly) {
      setState(() {});
    }
  }

  // Callback function that will be called on each state change
  void _onInteractionChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    // Remove the listener when the widget is disposed
    interactionState.removeListener(_onInteractionChanged);
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    CarbonAccessibilityPlugin.isHighContrastEnabled(context).then((value) {
      if (mounted) {
        setState(() {
          _isHighContrast = value;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final controlItemStateDeterminer = CarbonControlStateDeterminer(
      enabled: widget.onTap != null,
      isPressed: interactionState.isPressed,
      isHovered: interactionState.isHovered,
      isReadOnly: widget.readOnly,
    );

    final controlItemState = controlItemStateDeterminer.determineControlState();
    final controlItemBackgroundModifier = CarbonControlBackgroundModifier(
      context,
    );
    final controlBorderModifier = CarbonControlBorderModifier(context);
    final borderTokens = CarbonTheme.of(context).borderTokens;
    final componentsTokens = CarbonTheme.of(context).componentsTokens(context);
    final controlListItemTokens = componentsTokens.controlListItem;
    final controlItemTextModifier = CarbonControlTextModifier(context);

    return CarbonSkeletonLayout(
      visible: widget.skeleton,
      hasSecurityMargin: true,
      content: (context) => CarbonInheritedInteractionModel(
        state: interactionState,
        child: Padding(
          padding: widget.edgeToEdge
              ? EdgeInsets.zero
              : EdgeInsets.symmetric(
                  horizontal: CarbonTheme.of(context)
                      .gridScheme(context)
                      .margin,
                ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: controlItemBackgroundModifier.getBackgroundColor(
                        controlItemState,
                      ),
                      borderRadius: BorderRadius.circular(
                        borderTokens.radiusNone,
                      ),
                    ),
                    constraints: BoxConstraints(
                      minHeight: controlListItemTokens.sizeMinHeightDefault,
                      minWidth: controlListItemTokens.sizeMinWidth,
                      maxWidth: widget.constrainedMaxWidth
                          ? controlListItemTokens.sizeMaxWidth
                          : double.infinity,
                    ),
                    child: InkWell(
                      onTap: !(controlItemState == CarbonControlState.readOnly)
                          ? () {
                              interactionState.setPressed(true);
                              // Added to improve visual rendering fluidity by allowing Flutter
                              // to complete the current frame before executing the state change logic.
                              SchedulerBinding.instance.addPostFrameCallback((
                                _,
                              ) {
                                widget.onTap?.call();
                                interactionState.setPressed(false);
                              });
                            }
                          : null,
                      onHighlightChanged: widget.onTap != null
                          ? interactionState.setPressed
                          : null,
                      onHover: interactionState.setHovered,
                      highlightColor: ColorRawTokens.transparent,
                      hoverColor: controlListItemTokens.colorBgHover,
                      splashColor: ColorRawTokens.transparent,
                      child: Padding(
                        padding: EdgeInsetsDirectional.symmetric(
                          horizontal: controlListItemTokens.spacePaddingInline,
                          vertical:
                              controlListItemTokens.spacePaddingBlockDefault,
                        ),
                        child: IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: _isLongText()
                                ? CrossAxisAlignment.start
                                : CrossAxisAlignment.center,
                            children: widget.reversed
                                ? _buildStandardLayout(
                                    controlListItemTokens,
                                    controlItemState,
                                  )
                                : _buildInvertedLayout(
                                    controlListItemTokens,
                                    controlItemState,
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  //  ],
                  //),
                  if (widget.outlined ||
                      (widget.selected && interactionState.isPressed))
                    Positioned.fill(
                      child: IgnorePointer(
                        child: Container(
                          decoration: BoxDecoration(
                            border: CarbonBorder().borderAll(
                              color: controlBorderModifier.getBorderColor(
                                controlItemState,
                                widget.error,
                                widget.selected,
                                _isHighContrast,
                              ),
                              width: borderTokens.widthThin,
                            ),
                            borderRadius: BorderRadius.circular(
                              borderTokens.radiusNone,
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (widget.divider)
                    // Positioned is used here to precisely control the Divider's placement
                    // and to prevent a common 1-pixel rendering offset that can occur
                    // when using standard layout widgets, ensuring pixel-perfect alignment.
                    Positioned(
                      bottom: CarbonTheme.of(context)
                          .spaceScheme(context)
                          .fixedNone,
                      left: CarbonTheme.of(context)
                          .spaceScheme(context)
                          .fixedNone,
                      right: CarbonTheme.of(context)
                          .spaceScheme(context)
                          .fixedNone,
                      child: controlItemDivider(context),
                    ),
                ],
              ),
              // Error text below the component (under the divider), with its own padding
              if (widget.error &&
                  (widget.errorText != null &&
                      widget.errorText!.trim().isNotEmpty))
                Padding(
                  padding: EdgeInsetsDirectional.only(
                    start: controlListItemTokens.spacePaddingInline,
                    top: controlListItemTokens.spacePaddingBlockTopHelperText,
                    end: controlListItemTokens.spacePaddingInline,
                  ),
                  child: Text.rich(
                    MarkdownSpanBuilder.buildBoldOnly(
                      widget.errorText ?? '',
                      baseStyle: CarbonTheme.of(context).typographyTokens
                          .typeLabelDefaultMedium(context)
                          .copyWith(
                            color: controlItemTextModifier
                                .getErrorMessageTextColor(controlItemState),
                          ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  bool _isLongText() {
    return (widget.text.length > 150) ||
        ((widget.extraLabelText?.length ?? 0) > 0) ||
        ((widget.description?.length ?? 0) > 0);
  }

  Widget controlItemDivider(BuildContext context) {
    final actualThickness = CarbonTheme.of(context)
        .componentsTokens(context)
        .divider
        .borderWidth;
    final divider = CarbonDivider.horizontal(thickness: actualThickness);

    return Padding(
      padding: EdgeInsetsDirectional.all(
        CarbonTheme.of(context).spaceScheme(context).fixedNone,
      ),
      child: divider,
    );
  }

  List<Widget> _buildStandardLayout(
    CarbonListItemTokens controlListItem,
    CarbonControlState controlItemState,
  ) => [
    AbsorbPointer(
      child: Container(
        constraints: BoxConstraints(
          maxHeight: controlListItem.sizeMaxHeightAssetsContainer,
          minHeight: controlListItem.sizeIcon,
        ),
        alignment: Alignment.center,
        child: SizedBox(
          height: widget.componentType != CarbonControlItemType.switchButton
              ? CarbonControlIndicatorModifier(context)
                    .getSizeIndicator(widget.componentType, context)
              : CarbonTheme.of(context)
                    .componentsTokens(context)
                    .switchButton
                    .sizeHeightTrack,
          width: widget.componentType != CarbonControlItemType.switchButton
              ? CarbonControlIndicatorModifier(context)
                    .getSizeIndicator(widget.componentType, context)
              : null,
          child: widget.indicator(),
        ),
      ),
    ),
    Container(width: controlListItem.spaceColumnGap),
    _buildTextWithAdditionalAndDescription(controlListItem, controlItemState),
    if (widget.icon != null || widget.error)
      Container(width: controlListItem.spaceColumnGap),
    if (widget.icon != null && widget.error == false)
      Container(
        constraints: BoxConstraints(
          maxHeight: controlListItem.sizeMaxHeightAssetsContainer,
        ),
        alignment: Alignment.center,
        child: SizedBox(
          height: controlListItem.sizeIcon,
          width: controlListItem.sizeIcon,
          child: _buildIcon(
            context,
            widget.icon?.assetsName,
            controlItemState,
            false,
          ),
        ),
      ),
    if (widget.error)
      Container(
        constraints: BoxConstraints(
          maxHeight: controlListItem.sizeMaxHeightAssetsContainer,
        ),
        alignment: Alignment.center,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: controlListItem.spacePaddingInlineErrorIcon,
          ),
          child: SvgPicture.asset(
            excludeFromSemantics: true,
            width: controlListItem.sizeErrorIcon,
            height: controlListItem.sizeErrorIcon,
            AppAssets.icons.componentAlertImportantFill,
            package: CarbonTheme.of(context).packageName,
            colorFilter: ColorFilter.mode(
              CarbonControlTickModifier(context)
                  .getIconErrorColor(controlItemState),
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
  ];

  List<Widget> _buildInvertedLayout(
    CarbonListItemTokens controlListItem,
    CarbonControlState controlItemState,
  ) => [
    if (widget.icon != null && widget.error == false)
      Container(
        constraints: BoxConstraints(
          maxHeight: controlListItem.sizeMaxHeightAssetsContainer,
        ),
        alignment: Alignment.center,
        child: SizedBox(
          height: controlListItem.sizeIcon,
          width: controlListItem.sizeIcon,
          child: _buildIcon(
            context,
            widget.icon?.assetsName,
            controlItemState,
            false,
          ),
        ),
      ),
    if (widget.error)
      Container(
        constraints: BoxConstraints(
          maxHeight: controlListItem.sizeMaxHeightAssetsContainer,
        ),
        alignment: Alignment.center,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: controlListItem.spacePaddingInlineErrorIcon,
          ),
          child: SvgPicture.asset(
            excludeFromSemantics: true,
            AppAssets.icons.componentAlertImportantFill,
            package: CarbonTheme.of(context).packageName,
            colorFilter: ColorFilter.mode(
              CarbonControlTickModifier(context)
                  .getIconErrorColor(controlItemState),
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    if (widget.icon != null || widget.error)
      SizedBox(width: controlListItem.spaceColumnGap),
    _buildTextWithAdditionalAndDescription(controlListItem, controlItemState),
    SizedBox(width: controlListItem.spaceColumnGap),
    AbsorbPointer(
      child: Container(
        constraints: BoxConstraints(
          maxHeight: controlListItem.sizeMaxHeightAssetsContainer,
          minHeight: controlListItem.sizeIcon,
        ),
        alignment: Alignment.center,
        child: SizedBox(
          height: widget.componentType != CarbonControlItemType.switchButton
              ? controlListItem.sizeLoader
              : CarbonTheme.of(context)
                    .componentsTokens(context)
                    .switchButton
                    .sizeHeightTrack,
          width: widget.componentType != CarbonControlItemType.switchButton
              ? controlListItem.sizeLoader
              : null,
          child: widget.indicator(),
        ),
      ),
    ),
  ];

  Widget _buildTextWithAdditionalAndDescription(
    CarbonListItemTokens controlListItem,
    CarbonControlState controlItemState,
  ) {
    final controlItemTextModifier = CarbonControlTextModifier(context);
    final hasExtraLabelText = widget.extraLabelText?.trim().isNotEmpty ?? false;
    final hasDescription = widget.description?.trim().isNotEmpty ?? false;

    final List<Widget> columnChildren = [
      Text(
        widget.text,
        style: CarbonTheme.of(context).typographyTokens
            .typeLabelDefaultLarge(context)
            .copyWith(
              color: controlItemTextModifier.getTextColor(
                controlItemState,
                widget.error,
              ),
            ),
      ),
    ];
    if (hasExtraLabelText) {
      columnChildren.add(SizedBox(height: controlListItem.spaceRowGap));
      columnChildren.add(
        Text(
          widget.extraLabelText!,
          style: CarbonTheme.of(context).typographyTokens
              .typeLabelStrongMedium(context)
              .copyWith(
                color: controlItemTextModifier.getExtraLabelTextColor(
                  controlItemState,
                ),
              ),
        ),
      );
    }

    if (hasDescription) {
      columnChildren.add(SizedBox(height: controlListItem.spaceRowGap));
      columnChildren.add(
        Text(
          widget.description!,
          style: CarbonTheme.of(context).typographyTokens
              .typeLabelDefaultMedium(context)
              .copyWith(
                color: controlItemTextModifier.getDescriptionTextColor(
                  controlItemState,
                ),
              ),
        ),
      );
    }

    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min, // prevents taking full height
        children: columnChildren,
      ),
    );
  }

  Widget _buildIcon(
    BuildContext context,
    String? assetName,
    CarbonControlState controlItemState,
    bool isError,
  ) {
    final controlItemTextModifier = CarbonControlTextModifier(context);

    return Container(
      color: widget.icon != null && !widget.icon!.tinted
          ? widget.icon?.backgroundColor
          : null,
      child: SvgPicture.asset(
        excludeFromSemantics: true,
        matchTextDirection: true,
        assetName ?? "",
        fit: BoxFit.contain,
        colorFilter: widget.icon != null && widget.icon!.tinted
            ? ColorFilter.mode(
                controlItemTextModifier.getTextColor(controlItemState, isError),
                BlendMode.srcIn,
              )
            : null,
      ),
    );
  }
}
