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

/// {@category Chip}
library;

import 'package:flutter/foundation.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:carbon_accessibility_plugin/carbon_accessibility_plugin.dart';
import 'package:carbon_core/components/chip/internal/carbon_chip_background_modifier.dart';
import 'package:carbon_core/components/chip/internal/carbon_chip_border_modifier.dart';
import 'package:carbon_core/components/chip/internal/carbon_chip_control_state.dart';
import 'package:carbon_core/components/chip/internal/carbon_chip_icon_style_modifier.dart';
import 'package:carbon_core/components/chip/internal/carbon_chip_text_style_modifier.dart';
import 'package:carbon_core/components/common/CarbonBorder.dart';
import 'package:carbon_core/components/common/carbon_icon.dart';
import 'package:carbon_core/components/control/internal/interaction/carbon_inherited_interaction_model.dart';
import 'package:carbon_core/components/skeleton/internal/carbon_skeleton_layout.dart';
import 'package:carbon_core/components/skeleton/carbon_skeleton_provider.dart';
import 'package:carbon_core/components/utilities/app_assets.dart';
import 'package:carbon_core/l10n/gen/carbon_localizations.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

///The [CarbonChipLayout] defines the layout of the chip’s content.
///
/// This enum controls whether the chip displays text, an icon, or both.
enum CarbonChipLayout { textOnly, iconAndText, iconOnly }

/// The [CarbonChipStyle] defines the chip's visual behavior and feedback.
enum CarbonChipStyle { defaultStyle, selected }

///
/// [Carbon Chip design guidelines](https://r.orange.fr/r/S-carbon-doc-filter-chip)
///
/// **Reference design version : 1.5.0**
///
/// Filter chip is a UI element that allows to select or deselect an option within a series, and is commonly used to capture filtering decisions.
/// Filter chip allows to filter content by being selected or deselected. It can be toggled "On" or "Off" to refine displayed results,
/// and selected Filter Chips remain visually distinct to indicate active filters.
///
/// This version of the filter chip uses the *text only* layout which is the most used layout.
/// Other layouts are available for this component: *text + icon* and *icon only*.
///
/// Parameters:
/// - [label]: Text label displayed in the chip.
/// - [icon]: Icon displayed in the chip. Use an icon to add additional affordance where the icon has a clear and well-established meaning.
/// - [selected]: Whether this chip is selected or not. If this value is null so the component is in disabled state.
/// - [onSelected] : Called when this chip is clicked. A null value indicates that the component is disabled.
/// - [skeleton]: Whether to display a skeleton in place of the filter chip.
///
/// ### You can use [CarbonFilterChip] component in your project, customizing parameters as needed :
///
/// **Text only filter chip :**
/// This is the default layout of the component.
///
///
/// ```dart
/// CarbonFilterChip(
///       label: 'Label',
///       selected: true,
///       onSelected: () {},
///     );
/// ```
///
/// **Text with icon filter chip :**
///
/// ```dart
/// CarbonFilterChip.icon(
///   label: 'Label',
///   icon: CarbonIcon('assets/ic_chip_heart.svg'),
///   selected: true,
///   onSelected: (bool selected) {},
/// )
/// ```
///
/// **Text only filter chip with Skeleton :**
///
/// ```dart
/// CarbonFilterChip(
///       label: 'Label',
///       selected: true,
///       onSelected: () {},
///       skeleton: true,
///     );
/// ```
class CarbonFilterChip extends StatefulWidget {
  final String? label;
  @Deprecated(
    "This parameter is deprecated and will be removed in a future version. Use icon instead in CarbonFilterChip.icon constructor .",
  )
  final String? avatar;
  final CarbonIcon? icon;
  @Deprecated(
    "This parameter is deprecated and will be removed in a future version. Use icon.semanticsLabel instead in CarbonFilterChip.icon constructor .",
  )
  final String? contentDescription;
  final bool selected;
  final ValueChanged<bool>? onSelected;
  final bool skeleton;

  /// Creates a text-only [CarbonFilterChip].
  ///
  /// This is the default constructor. The [label] parameter must be provided to display the text.
  const CarbonFilterChip({
    super.key,
    this.label,
    @Deprecated(
      "This parameter is deprecated and will be removed in a future version. Use icon instead in CarbonFilterChip.icon constructor .",
    )
    this.avatar,
    this.selected = false,
    this.onSelected,
    this.skeleton = false,
  }) : contentDescription = null,
       icon = null;

  /// Creates an [CarbonFilterChip] with a text and an icon.
  ///
  /// Use this constructor to display an [icon] alongside the [label].
  /// If only an icon is provided (without a label), it acts as an icon-only chip.
  const CarbonFilterChip.icon({
    super.key,
    this.label,
    this.icon,
    this.selected = false,
    this.onSelected,
    this.contentDescription,
    this.skeleton = false,
  }) : avatar = null;

  @override
  State<CarbonFilterChip> createState() => _CarbonFilterChipState();

  /// Property that detects and returns the chip layout based on the provided elements (text and/or icon)
  CarbonChipLayout get layout => _detectLayout(label, avatar, icon);

  static CarbonChipLayout _detectLayout(
    String? label,
    String? avatar,
    CarbonIcon? icon,
  ) {
    if (label != null && (icon != null || avatar != null)) {
      return CarbonChipLayout.iconAndText;
    } else if (label != null) {
      return CarbonChipLayout.textOnly;
    } else if (icon != null || avatar != null) {
      return CarbonChipLayout.iconOnly;
    }
    return CarbonChipLayout.textOnly;
  }
}

class _CarbonFilterChipState extends State<CarbonFilterChip> {
  late FocusNode _focusNode;
  bool _isHovered = false;
  bool _isFocused = false;
  bool _isPressed = false;
  bool _isSelected = false;
  bool _isHighContrast = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() {
        _handleFocusChange(_focusNode.hasFocus);
      });
    });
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
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _handleFocusChange(bool focus) {
    if (widget.onSelected == null) {
      _isFocused = false; // Ignore focus changes if disabled
    }
    setState(() => _isFocused = focus);
  }

  @override
  Widget build(BuildContext context) {
    final isDisabled = widget.onSelected == null;
    final interactionModelHover = CarbonInheritedInteractionModel.of(
      context,
      InteractionAspect.hover,
    );
    final interactionModelPressed = CarbonInheritedInteractionModel.of(
      context,
      InteractionAspect.pressed,
    );
    final isHovered = interactionModelHover?.state.isHovered ?? false;
    final isPressed = interactionModelPressed?.state.isPressed ?? false;

    // The focused branch bypasses the skeleton layout.
    if (widget.skeleton || CarbonSkeletonProvider.isEnabledOf(context)) {
      _isFocused = false;
    }

    final chipStateDeterminer = CarbonChipControlStateDeterminer(
      enabled: !isDisabled,
      isPressed: _isPressed || isPressed,
      isHovered: isHovered || _isHovered,
      isFocused: _isFocused,
    );

    final chipState = chipStateDeterminer.determineControlState();
    final chipBorderModifier = CarbonChipControlBorderModifier(context);
    final chipTextColorModifier = CarbonChipControlTextColorModifier(context);
    final chipIconColorModifier = CarbonChipControlIconColorModifier(context);
    final chipBackgroundColorModifier =
        CarbonChipControlBackgroundColorModifier(context);

    return _buildFilterChip(
      context,
      chipBorderModifier,
      chipTextColorModifier,
      chipBackgroundColorModifier,
      chipIconColorModifier,
      chipState,
      isDisabled,
    );
  }

  Widget _buildFilterChip(
    BuildContext context,
    CarbonChipControlBorderModifier chipBorderModifier,
    CarbonChipControlTextColorModifier chipTextColorModifier,
    CarbonChipControlBackgroundColorModifier chipBgColorModifier,
    CarbonChipControlIconColorModifier chipIconColorModifier,
    CarbonChipControlState chipState,
    bool isDisabled,
  ) {
    // The InkWell and semantics wrap the skeleton layout and must also
    // respond to the local or shared skeleton state.
    final isSkeletonVisible =
        widget.skeleton || CarbonSkeletonProvider.isEnabledOf(context);
    final chipToken = CarbonTheme.of(context).componentsTokens(context).chip;
    final borderTokens = CarbonTheme.of(context).borderTokens;
    final l10n = CarbonLocalizations.of(context);
    final enabled = widget.onSelected != null;
    final resolvedSemanticsLabel =
        widget.contentDescription ?? widget.icon?.semanticsLabel;

    String? accessibilityLabel = widget.label == null && widget.icon != null
        ? resolvedSemanticsLabel
        : widget.label;
    String? accessibilityHint;

    if (defaultTargetPlatform == TargetPlatform.iOS) {
      accessibilityHint = enabled && widget.selected == true
          ? l10n?.core_filterChip_hint_unselected_a11y
          : enabled && widget.selected == false
          ? l10n?.core_filterChip_hint_selected_a11y
          : null;
    }

    return Semantics(
      button: isSkeletonVisible ? null : true,
      enabled: isSkeletonVisible ? null : enabled,
      label: isSkeletonVisible ? null : accessibilityLabel,
      selected: isSkeletonVisible ? null : widget.selected,
      hint: isSkeletonVisible ? null : accessibilityHint,
      child: Material(
        color: ColorRawTokens.transparent,
        child: Container(
          constraints: BoxConstraints(
            minHeight: chipToken.sizeMinHeightInteractiveArea,
          ),
          child: InkWell(
            focusNode: _focusNode,
            canRequestFocus: !isDisabled && !isSkeletonVisible,
            onTap: isDisabled || isSkeletonVisible
                ? null
                : () {
                    _updateSelectedData();
                  },
            splashColor: ColorRawTokens.transparent,
            highlightColor: ColorRawTokens.transparent,
            focusColor: ColorRawTokens.transparent,
            hoverColor: ColorRawTokens.transparent,
            onHover: (hovering) {
              setState(() {
                if (!isDisabled) {
                  _isHovered = hovering;
                }
              });
            },
            onHighlightChanged: (highlighted) {
              setState(() {
                if (!isDisabled) {
                  _isSelected = highlighted;
                  _isPressed = highlighted;
                }
              });
            },
            child: _isFocused
                ? Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    children: [
                      // Border exterior
                      Positioned(
                        top: borderTokens.widthFocus / 2,
                        bottom: borderTokens.widthFocus / 2,
                        left: -borderTokens.widthFocus / 2,
                        right: -borderTokens.widthFocus / 2,
                        child: Container(
                          decoration: BoxDecoration(
                            border: CarbonBorder().borderAll(
                              color: CarbonTheme.of(context)
                                  .colorScheme(context)
                                  .borderFocus,
                              width: borderTokens.widthFocus,
                            ),
                            borderRadius: BorderRadius.circular(
                              CarbonTheme.of(context)
                                      .componentsTokens(context)
                                      .chip
                                      .borderRadius +
                                  CarbonTheme.of(context)
                                      .borderTokens
                                      .widthFocus,
                            ),
                          ),
                        ),
                      ),

                      // Border interior + content
                      Container(
                        decoration: BoxDecoration(
                          border: CarbonBorder().borderAll(
                            color: CarbonTheme.of(context)
                                .colorScheme(context)
                                .borderFocusInset,
                            width: borderTokens.widthFocusInset,
                          ),
                          borderRadius: BorderRadius.circular(
                            CarbonTheme.of(context)
                                .componentsTokens(context)
                                .chip
                                .borderRadius,
                          ),
                        ),
                        child: _buildLayout(
                          context,
                          chipBorderModifier,
                          chipIconColorModifier,
                          chipBgColorModifier,
                          chipTextColorModifier,
                          chipState,
                          isDisabled,
                        ),
                      ),
                    ],
                  )
                : Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    children: [
                      // Border interior + content
                      CarbonSkeletonLayout(
                        visible: widget.skeleton,
                        hasSecurityMargin: false,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            CarbonTheme.of(context)
                                .componentsTokens(context)
                                .chip
                                .borderRadius,
                          ),
                        ),
                        content: (context) => Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              CarbonTheme.of(context)
                                  .componentsTokens(context)
                                  .chip
                                  .borderRadius,
                            ),
                          ),
                          child: _buildLayout(
                            context,
                            chipBorderModifier,
                            chipIconColorModifier,
                            chipBgColorModifier,
                            chipTextColorModifier,
                            chipState,
                            isDisabled,
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildIconOnly(
    BuildContext context,
    CarbonChipControlBorderModifier chipBorderModifier,
    CarbonChipControlIconColorModifier chipIconColorModifier,
    CarbonChipControlBackgroundColorModifier chipBgColorModifier,
    CarbonChipControlState chipState,
    bool isDisabled,
  ) {
    final chipToken = CarbonTheme.of(context).componentsTokens(context).chip;
    final theme = CarbonTheme.of(context);

    return Stack(
      children: [
        // Draws the border behind the content without affecting layout size.
        // This allows the border (e.g. thickness or color) to change dynamically
        // without causing layout shifts or visual "jumps" in the UI.
        // Positioned.fill ensures the border exactly wraps the content's area
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              border: chipBorderModifier.getBorder(
                chipState,
                _isHighContrast,
                widget.selected,
              ),
              borderRadius: BorderRadius.circular(
                CarbonTheme.of(context)
                    .componentsTokens(context)
                    .chip
                    .borderRadius,
              ),
            ),
          ),
        ),

        // Content (e.g., Row with label)...
        ClipRRect(
          borderRadius: BorderRadius.circular(
            CarbonTheme.of(context).componentsTokens(context).chip.borderRadius,
          ),
          child: Container(
            width: !widget.selected ? chipToken.sizeMinWidth : null,
            color: chipBgColorModifier.getBackgroundColor(
              chipState,
              widget.selected,
            ),
            padding: EdgeInsetsDirectional.only(
              top: chipToken.spacePaddingBlockIconOnly,
              bottom: chipToken.spacePaddingBlockIconOnly,
              start: chipToken.spacePaddingInlineIcon,
              end: chipToken.spacePaddingInlineIcon,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: widget.selected
                  ? chipToken.spaceColumnGapIcon
                  : theme.spaceScheme(context).fixedNone,
              children: [
                Visibility(
                  visible: widget.selected,
                  child: ExcludeSemantics(
                    child: SvgPicture.asset(
                      AppAssets.icons.componentChipTick,
                      package: CarbonTheme.of(context).packageName,
                      fit: BoxFit.contain,
                      width: MediaQuery.textScalerOf(context)
                          .scale(chipToken.sizeIcon),
                      height: MediaQuery.textScalerOf(context)
                          .scale(chipToken.sizeIcon),
                      colorFilter: ColorFilter.mode(
                        chipIconColorModifier.getTickColor(
                          chipState,
                          _isHighContrast,
                        ),
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                ExcludeSemantics(
                  child: _buildIcon(
                    context,
                    widget.avatar ?? widget.icon?.assetsName ?? "",
                    chipState,
                    widget.selected,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildIconAndText(
    BuildContext context,
    CarbonChipControlBorderModifier chipBorderModifier,
    CarbonChipControlTextColorModifier chipTextColorModifier,
    CarbonChipControlIconColorModifier chipIconColorModifier,
    CarbonChipControlBackgroundColorModifier chipBgColorModifier,
    CarbonChipControlState chipState,
    bool isDisabled,
  ) {
    final chipToken = CarbonTheme.of(context).componentsTokens(context).chip;

    return Stack(
      children: [
        // Draws the border behind the content without affecting layout size.
        // This allows the border (e.g. thickness or color) to change dynamically
        // without causing layout shifts or visual "jumps" in the UI.
        // Positioned.fill ensures the border exactly wraps the content's area
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              border: chipBorderModifier.getBorder(
                chipState,
                _isHighContrast,
                widget.selected,
              ),
              borderRadius: BorderRadius.circular(
                CarbonTheme.of(context)
                    .componentsTokens(context)
                    .chip
                    .borderRadius,
              ),
            ),
          ),
        ),

        // Content (e.g., Row with icon and label)...
        ClipRRect(
          borderRadius: BorderRadius.circular(
            CarbonTheme.of(context).componentsTokens(context).chip.borderRadius,
          ),
          child: Container(
            //margin: EdgeInsets.all(1),
            color: chipBgColorModifier.getBackgroundColor(
              chipState,
              widget.selected,
            ),
            padding: EdgeInsetsDirectional.only(
              top: chipToken.spacePaddingBlock,
              bottom: chipToken.spacePaddingBlock,
              start: widget.selected == true
                  ? chipToken.spacePaddingInlineIcon
                  : chipToken.spacePaddingInlineIconNone,
              end: chipToken.spacePaddingInlineIcon,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (widget.selected) ...[
                  ExcludeSemantics(
                    child: SvgPicture.asset(
                      AppAssets.icons.componentChipTick,
                      package: CarbonTheme.of(context).packageName,
                      width: MediaQuery.textScalerOf(context)
                          .scale(chipToken.sizeIcon),
                      height: MediaQuery.textScalerOf(context)
                          .scale(chipToken.sizeIcon),
                      fit: BoxFit.contain,
                      colorFilter: ColorFilter.mode(
                        chipIconColorModifier.getTickColor(
                          chipState,
                          _isHighContrast,
                        ),
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  SizedBox(width: chipToken.spaceColumnGapIcon),
                ],
                Flexible(
                  child: ExcludeSemantics(
                    child: Text(
                      widget.label ?? "",
                      textAlign: TextAlign.start,
                      style: CarbonTheme.of(context).typographyTokens
                          .typeLabelModerateMedium(context)
                          .copyWith(
                            color: chipTextColorModifier.getTextColor(
                              chipState,
                              _isHighContrast,
                              widget.selected,
                            ),
                          ),
                    ),
                  ),
                ),
                SizedBox(width: chipToken.spaceColumnGapIcon),
                ExcludeSemantics(
                  child: _buildIcon(
                    context,
                    widget.avatar ?? widget.icon?.assetsName ?? "",
                    chipState,
                    widget.selected,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextOnly(
    BuildContext context,
    CarbonChipControlBorderModifier chipBorderModifier,
    CarbonChipControlTextColorModifier chipTextColorModifier,
    CarbonChipControlBackgroundColorModifier chipBgColorModifier,
    CarbonChipControlIconColorModifier chipIconColorModifier,
    CarbonChipControlState chipState,
    bool isDisabled,
  ) {
    final chipToken = CarbonTheme.of(context).componentsTokens(context).chip;

    return Stack(
      children: [
        // Draws the border behind the content without affecting layout size.
        // This allows the border (e.g. thickness or color) to change dynamically
        // without causing layout shifts or visual "jumps" in the UI.
        // Positioned.fill ensures the border exactly wraps the content's area
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              border: chipBorderModifier.getBorder(
                chipState,
                _isHighContrast,
                widget.selected,
              ),
              borderRadius: BorderRadius.circular(
                CarbonTheme.of(context)
                    .componentsTokens(context)
                    .chip
                    .borderRadius,
              ),
            ),
          ),
        ),

        // Content (e.g., Row with label)...
        ClipRRect(
          borderRadius: BorderRadius.circular(
            CarbonTheme.of(context).componentsTokens(context).chip.borderRadius,
          ),
          child: Container(
            color: chipBgColorModifier.getBackgroundColor(
              chipState,
              widget.selected,
            ),
            padding: EdgeInsetsDirectional.only(
              top: chipToken.spacePaddingBlock,
              bottom: chipToken.spacePaddingBlock,
              start: widget.selected == true
                  ? chipToken.spacePaddingInlineIcon
                  : chipToken.spacePaddingInlineIconNone,
              end: chipToken.spacePaddingInlineIconNone,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (widget.selected) ...[
                  ExcludeSemantics(
                    child: SvgPicture.asset(
                      width: MediaQuery.textScalerOf(context)
                          .scale(chipToken.sizeIcon),
                      height: MediaQuery.textScalerOf(context)
                          .scale(chipToken.sizeIcon),
                      AppAssets.icons.componentChipTick,
                      package: CarbonTheme.of(context).packageName,
                      fit: BoxFit.contain,
                      colorFilter: ColorFilter.mode(
                        chipIconColorModifier.getTickColor(
                          chipState,
                          _isHighContrast,
                        ),
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  SizedBox(width: chipToken.spaceColumnGapIcon),
                ],
                Flexible(
                  child: ExcludeSemantics(
                    child: Text(
                      widget.label ?? "",
                      textAlign: TextAlign.start,
                      style: CarbonTheme.of(context).typographyTokens
                          .typeLabelModerateMedium(context)
                          .copyWith(
                            color: chipTextColorModifier.getTextColor(
                              chipState,
                              _isHighContrast,
                              widget.selected,
                            ),
                          ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLayout(
    BuildContext context,
    CarbonChipControlBorderModifier chipBorderModifier,
    CarbonChipControlIconColorModifier chipIconColorModifier,
    CarbonChipControlBackgroundColorModifier chipBgColorModifier,
    CarbonChipControlTextColorModifier chipTextColorModifier,
    CarbonChipControlState chipState,
    bool isDisabled,
  ) {
    switch (widget.layout) {
      case CarbonChipLayout.iconOnly:
        return _buildIconOnly(
          context,
          chipBorderModifier,
          chipIconColorModifier,
          chipBgColorModifier,
          chipState,
          isDisabled,
        );
      case CarbonChipLayout.iconAndText:
        return _buildIconAndText(
          context,
          chipBorderModifier,
          chipTextColorModifier,
          chipIconColorModifier,
          chipBgColorModifier,
          chipState,
          isDisabled,
        );
      case CarbonChipLayout.textOnly:
        return _buildTextOnly(
          context,
          chipBorderModifier,
          chipTextColorModifier,
          chipBgColorModifier,
          chipIconColorModifier,
          chipState,
          isDisabled,
        );
    }
  }

  void _updateSelectedData() {
    _isSelected = !_isSelected;
    // Added to improve visual rendering fluidity by allowing Flutter
    // to complete the current frame before executing the state change logic.
    SchedulerBinding.instance.addPostFrameCallback((_) {
      bool? newValue;
      newValue = !widget.selected;
      widget.onSelected!(newValue);
      widget.selected == newValue;
    });
  }

  Widget _buildIcon(
    BuildContext context,
    String assetName,
    CarbonChipControlState controlItemState,
    bool selected,
  ) {
    final controlIconModifier = CarbonChipControlIconColorModifier(context);
    final sizeIcon = CarbonTheme.of(context)
        .componentsTokens(context)
        .chip
        .sizeIcon;
    final notTinted = widget.icon != null && !widget.icon!.tinted;

    return Container(
      color: notTinted && widget.icon?.backgroundColor != null
          ? widget.icon?.backgroundColor
          : null,
      child: SvgPicture.asset(
        matchTextDirection: true,
        assetName,
        fit: BoxFit.contain,
        width: sizeIcon,
        height: sizeIcon,
        colorFilter: notTinted
            ? null
            : ColorFilter.mode(
                controlIconModifier.getIconColor(
                  controlItemState,
                  selected,
                ), //selected always true when buildIcon
                BlendMode.srcIn,
              ),
      ),
    );
  }
}
