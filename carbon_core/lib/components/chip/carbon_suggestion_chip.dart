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

import 'package:material_ui/material_ui.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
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
import 'package:carbon_core/l10n/gen/carbon_localizations.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

///The [CarbonChipLayout] defines the layout of the chip’s content.
///
/// This enum controls whether the chip displays text, an icon, or both.
enum CarbonChipLayout { textOnly, iconAndText, iconOnly }

/// The [CarbonChipStyle] defines the chip's visual behavior and feedback.
enum CarbonChipStyle { defaultStyle, selected }

///
/// [Carbon Chip design guidelines](https://r.orange.fr/r/S-carbon-doc-suggestion-chip)
///
/// **Reference design version : 1.5.0**
///
/// Suggestion chip is a UI element that allows to present recommended or predictive options
/// based on user’s input or context, and is commonly used to capture filtering decisions.
///
/// This version of the suggestion chip uses the *text only* layout which is the most used layout.
/// Other layouts are available for this component: *text + icon* and *icon only*.
///
/// Parameters:
/// - [label]: Label displayed in the suggestion chip which describes the chip option.
/// - [icon]: Icon displayed in the suggestion chip. Use an icon to add additional affordance where the icon has a clear and well-established meaning.
/// - [onPressed]: Callback invoked when the suggestion chip is clicked.
/// - [skeleton]: Whether to display a skeleton in place of the suggestion chip.
///
/// ### You can use [CarbonSuggestionChip] component in your project, customizing parameters as needed :
///
/// **Text only suggestion chip :**
/// This is the default layout of the component.
///
///
/// ```dart
/// CarbonSuggestionChip(
///       label: 'Label',
///       onPressed: () {}
///     );
/// ```
///
/// **Text with icon suggestion chip :**
///
/// ```dart
/// CarbonSuggestionChip.icon(
///   label: 'Label',
///   icon: CarbonIcon('assets/ic_chip_heart.svg'),
///   onPressed: () {},
/// )
/// ```
///
/// **Text only suggestion chip with Skeleton :**
///
/// ```dart
/// CarbonSuggestionChip(
///       label: 'Label',
///       onPressed: () {},
///       skeleton: true,
///     );
/// ```
///
class CarbonSuggestionChip extends StatefulWidget {
  final String? label;
  @Deprecated(
    "This parameter is deprecated and will be removed in a future version. Use icon instead in CarbonSuggestionChip.icon constructor .",
  )
  final String? avatar;
  final CarbonIcon? icon;
  @Deprecated(
    "This parameter is deprecated and will be removed in a future version. Use icon.semanticsLabel instead in CarbonSuggestionChip.icon constructor .",
  )
  final String? contentDescription;
  final VoidCallback? onPressed;
  final bool skeleton;

  /// Creates a text-only [CarbonSuggestionChip].
  ///
  /// This is the default constructor. The [label] parameter must be provided to display the text.
  const CarbonSuggestionChip({
    super.key,
    this.label,
    @Deprecated(
      "This parameter is deprecated and will be removed in a future version. Use icon instead in CarbonSuggestionChip.icon constructor .",
    )
    this.avatar,
    @Deprecated(
      "This parameter is deprecated and will be removed in a future version. Use icon.semanticsLabel instead in CarbonSuggestionChip.icon constructor .",
    )
    this.contentDescription,
    this.onPressed,
    this.skeleton = false,
  }) : icon = null;

  /// Creates an [CarbonSuggestionChip] with a text and an icon.
  ///
  /// Use this constructor to display an [icon] alongside the [label].
  /// If only an icon is provided (without a label), it acts as an icon-only chip.
  const CarbonSuggestionChip.icon({
    super.key,
    this.label,
    this.icon,
    this.onPressed,
    this.skeleton = false,
  }) : avatar = null,
       contentDescription = null;

  @override
  State<CarbonSuggestionChip> createState() => _CarbonSuggestionChipState();

  /// Property that detects and returns the chip layout based on the provided elements (text and/or icon)
  CarbonChipLayout get layout => _detectLayout(label, avatar, icon?.assetsName);

  static CarbonChipLayout _detectLayout(
    String? label,
    String? avatar,
    String? icon,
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

class _CarbonSuggestionChipState extends State<CarbonSuggestionChip> {
  late FocusNode _focusNode;
  bool _isHovered = false;
  bool _isPressed = false;
  bool _isFocused = false;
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
    if (widget.onPressed == null) {
      _isFocused = false; // Ignore focus changes if disabled
    }
    setState(() => _isFocused = focus);
  }

  @override
  Widget build(BuildContext context) {
    final isDisabled = widget.onPressed == null;
    final interactionModelHover = CarbonInheritedInteractionModel.of(
      context,
      InteractionAspect.hover,
    );
    final interactionModelPressed = CarbonInheritedInteractionModel.of(
      context,
      InteractionAspect.pressed,
    );
    // The focus border is outside the skeleton layout.
    if (widget.skeleton || CarbonSkeletonProvider.isEnabledOf(context)) {
      _isFocused = false;
    }
    final isHovered = interactionModelHover?.state.isHovered ?? false;
    final isPressed = interactionModelPressed?.state.isPressed ?? false;
    final chipStateDeterminer = CarbonChipControlStateDeterminer(
      enabled: !isDisabled,
      isPressed: isPressed || _isPressed,
      isHovered: isHovered || _isHovered,
      isFocused: _isFocused,
    );
    final chipState = chipStateDeterminer.determineControlState();
    final chipBorderModifier = CarbonChipControlBorderModifier(context);
    final chipTextColorModifier = CarbonChipControlTextColorModifier(context);
    final chipIconColorModifier = CarbonChipControlIconColorModifier(context);
    final chipBackgroundColorModifier =
        CarbonChipControlBackgroundColorModifier(context);

    return _buildSuggestionChip(
      context,
      chipBorderModifier,
      chipTextColorModifier,
      chipBackgroundColorModifier,
      chipIconColorModifier,
      chipState,
      isDisabled,
    );
  }

  Widget _buildSuggestionChip(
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
    return Semantics(
      enabled: isSkeletonVisible ? null : !isDisabled,
      child: Material(
        color: ColorRawTokens.transparent,
        child: Container(
          constraints: BoxConstraints(
            minHeight: chipToken.sizeMinHeightInteractiveArea,
          ),
          child: InkWell(
            onTap: isSkeletonVisible ? null : widget.onPressed,
            focusNode: _focusNode,
            canRequestFocus: !isDisabled && !isSkeletonVisible,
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
                  _isPressed = highlighted;
                }
              });
            },
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                // Border exterior
                if (_isFocused)
                  Positioned(
                    top: borderTokens.widthFocus / 2,
                    bottom: borderTokens.widthFocus / 2,
                    left: -borderTokens.widthFocus / 2,

                    /// to be changed to enhancement the focus.
                    right: -borderTokens.widthFocus / 2,

                    /// to be changed to enhancement the focus.
                    child: Container(
                      decoration: BoxDecoration(
                        border: CarbonBorder().borderAll(
                          color: CarbonTheme.of(context)
                              .colorScheme(context)
                              .borderFocus,
                          width: CarbonTheme.of(context)
                              .borderTokens
                              .widthFocus,
                        ),
                        borderRadius: BorderRadius.circular(
                          CarbonTheme.of(context)
                                  .componentsTokens(context)
                                  .chip
                                  .borderRadius +
                              CarbonTheme.of(context).borderTokens.widthFocus,
                        ),
                      ),
                    ),
                  ),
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
                      border: CarbonBorder().borderAll(
                        color: _isFocused
                            ? CarbonTheme.of(context)
                                  .colorScheme(context)
                                  .borderFocusInset
                            : ColorRawTokens.transparent,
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
                ),
              ],
            ),
          ),
        ),
      ),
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
    final chipBackgroundColorModifier =
        CarbonChipControlBackgroundColorModifier(context);

    switch (widget.layout) {
      case CarbonChipLayout.iconOnly:
        return _buildChipIconOnly(
          context,
          chipBorderModifier,
          chipIconColorModifier,
          chipBgColorModifier,
          chipState,
          isDisabled,
        );
      case CarbonChipLayout.iconAndText:
        return _buildChipIconAndText(
          context,
          chipBorderModifier,
          chipTextColorModifier,
          chipIconColorModifier,
          chipBgColorModifier,
          chipState,
          isDisabled,
        );
      case CarbonChipLayout.textOnly:
        return _buildChipTextOnly(
          context,
          chipBorderModifier,
          chipTextColorModifier,
          chipBackgroundColorModifier,
          chipState,
          isDisabled,
        );
    }
  }

  Widget _buildChipIconOnly(
    BuildContext context,
    CarbonChipControlBorderModifier chipBorderModifier,
    CarbonChipControlIconColorModifier chipIconColorModifier,
    CarbonChipControlBackgroundColorModifier chipBgColorModifier,
    CarbonChipControlState chipState,
    bool isDisabled,
  ) {
    final chipToken = CarbonTheme.of(context).componentsTokens(context).chip;
    final l10n = CarbonLocalizations.of(context);
    final resolvedSemanticsLabel =
        widget.icon != null && widget.icon!.semanticsLabel != null
        ? widget.icon!.semanticsLabel
        : widget.contentDescription ?? l10n?.core_chip_chip_icon_a11y;

    return Semantics(
      label: resolvedSemanticsLabel,
      button: true,
      enabled: widget.onPressed != null,
      child: Stack(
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
              CarbonTheme.of(context)
                  .componentsTokens(context)
                  .chip
                  .borderRadius,
            ),
            child: Container(
              color: chipBgColorModifier.getBackgroundColor(chipState),
              width: chipToken.sizeMinWidth,
              padding: EdgeInsetsDirectional.symmetric(
                vertical: chipToken.spacePaddingBlockIconOnly,
                horizontal: chipToken.spacePaddingInlineIcon,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ExcludeSemantics(
                    child: _buildIcon(
                      context,
                      widget.avatar ?? widget.icon?.assetsName ?? "",
                      chipState,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChipIconAndText(
    BuildContext context,
    CarbonChipControlBorderModifier chipBorderModifier,
    CarbonChipControlTextColorModifier chipTextColorModifier,
    CarbonChipControlIconColorModifier chipIconColorModifier,
    CarbonChipControlBackgroundColorModifier chipBgColorModifier,
    CarbonChipControlState chipState,
    bool isDisabled,
  ) {
    final chipToken = CarbonTheme.of(context).componentsTokens(context).chip;

    return Semantics(
      button: true,
      enabled: widget.onPressed != null,
      child: Stack(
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
              CarbonTheme.of(context)
                  .componentsTokens(context)
                  .chip
                  .borderRadius,
            ),
            child: Container(
              color: chipBgColorModifier.getBackgroundColor(chipState),
              padding: EdgeInsetsDirectional.only(
                top: chipToken.spacePaddingBlock,
                bottom: chipToken.spacePaddingBlock,
                start: chipToken.spacePaddingInlineIcon,
                end: chipToken.spacePaddingInlineIconNone,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ExcludeSemantics(
                    child: _buildIcon(
                      context,
                      widget.avatar ?? widget.icon?.assetsName ?? "",
                      chipState,
                    ),
                  ),
                  SizedBox(width: chipToken.spaceColumnGapIcon),
                  Flexible(
                    child: Text(
                      widget.label ?? "",
                      textAlign: TextAlign.start,
                      style: CarbonTheme.of(context).typographyTokens
                          .typeLabelModerateMedium(context)
                          .copyWith(
                            color: chipTextColorModifier.getTextColor(
                              chipState,
                              _isHighContrast,
                            ),
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChipTextOnly(
    BuildContext context,
    CarbonChipControlBorderModifier chipBorderModifier,
    CarbonChipControlTextColorModifier chipTextColorModifier,
    CarbonChipControlBackgroundColorModifier chipBgColorModifier,
    CarbonChipControlState chipState,
    bool isDisabled,
  ) {
    final chipToken = CarbonTheme.of(context).componentsTokens(context).chip;

    return Semantics(
      button: true,
      enabled: widget.onPressed != null,
      child: Stack(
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
              CarbonTheme.of(context)
                  .componentsTokens(context)
                  .chip
                  .borderRadius,
            ),
            child: Container(
              color: chipBgColorModifier.getBackgroundColor(chipState),
              padding: EdgeInsetsDirectional.symmetric(
                vertical: chipToken.spacePaddingBlock,
                horizontal: chipToken.spacePaddingInlineIconNone,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      widget.label ?? "",
                      textAlign: TextAlign.start,
                      style: CarbonTheme.of(context).typographyTokens
                          .typeLabelModerateMedium(context)
                          .copyWith(
                            color: chipTextColorModifier.getTextColor(
                              chipState,
                              _isHighContrast,
                            ),
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Constructs and returns an SVG icon widget, styled according to the current control state and theme,
  /// with appropriate size and color filtering.
  Widget _buildIcon(
    BuildContext context,
    String assetName,
    CarbonChipControlState controlItemState,
  ) {
    final controlIconModifier = CarbonChipControlIconColorModifier(context);
    final sizeIcon = CarbonTheme.of(context)
        .componentsTokens(context)
        .chip
        .sizeIcon;

    final isTinted = widget.icon != null && widget.icon!.tinted;

    return Container(
      color: isTinted ? null : widget.icon?.backgroundColor,
      child: SvgPicture.asset(
        matchTextDirection: true,
        assetName,
        fit: BoxFit.contain,
        width: sizeIcon,
        height: sizeIcon,
        colorFilter: isTinted
            ? ColorFilter.mode(
                controlIconModifier.getIconColor(
                  controlItemState,
                  _isHighContrast,
                ),
                BlendMode.srcIn,
              )
            : null,
      ),
    );
  }
}
