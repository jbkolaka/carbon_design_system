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

/// {@category Tag}
library;

import 'package:material_ui/material_ui.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_svg/svg.dart';
import 'package:carbon_core/components/common/CarbonBorder.dart';
import 'package:carbon_core/components/control/internal/interaction/carbon_inherited_interaction_model.dart';
import 'package:carbon_core/components/skeleton/internal/carbon_skeleton_layout.dart';
import 'package:carbon_core/components/skeleton/carbon_skeleton_provider.dart';
import 'package:carbon_core/components/tag/internal/carbon_input_tag_background_modifier.dart';
import 'package:carbon_core/components/tag/internal/carbon_input_tag_border_modifier.dart';
import 'package:carbon_core/components/tag/internal/carbon_input_tag_icon_style_modifier.dart';
import 'package:carbon_core/components/tag/internal/carbon_tag_text_style_modifier.dart';
import 'package:carbon_core/components/utilities/app_assets.dart';
import 'package:carbon_core/l10n/gen/carbon_localizations.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

import 'internal/carbon_tag_control_state.dart';

///
/// [Carbon Input Tag Design Guidelines](https://r.orange.fr/r/S-carbon-doc-input-tag)
///
/// **Reference design version : 1.2.0**
///
/// Input tag is a UI element that allows to enter multiple values, each represented as a tag.
/// As users type and submit values (usually by pressing enter, comma, or tab),
/// each value is transformed into a tag. Input tag is often used for adding labels, categories, or participants.
///
/// Each tag displays a remove (close) icon. Users can remove a tag by clicking or tapping the remove icon.
/// Tags can also be removed using the keyboard: when a tag is focused, pressing Backspace or Delete removes it.
///
/// Parameters:
/// - [label]: Label displayed in the tag input which describes the tag option.
/// - [onPressed]: Callback invoked when the tag input is clicked to delete it.
/// - [skeleton]: Whether to display a skeleton in place of the input tag.

/// ### You can use [CarbonInputTag] like this :
///
///
/// ```dart
/// CarbonInputTag(
///       label: 'Label',
///       onPressed: () {}
///     );
/// ```
///
///
class CarbonInputTag extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool skeleton;

  const CarbonInputTag({
    super.key,
    required this.label,
    this.onPressed,
    this.skeleton = false,
  });

  @override
  State<CarbonInputTag> createState() => _CarbonInputTagState();
}

class _CarbonInputTagState extends State<CarbonInputTag> {
  late FocusNode _focusNode;
  bool _isHovered = false;
  bool _isPressed = false;
  bool _isFocused = false;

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
    final isHovered = interactionModelHover?.state.isHovered ?? false;
    final isPressed = interactionModelPressed?.state.isPressed ?? false;
    final tagStateDeterminer = CarbonTagControlStateDeterminer(
      enabled: !isDisabled,
      isPressed: isPressed || _isPressed,
      isHovered: isHovered || _isHovered,
      isFocused: _isFocused,
    );
    final tagState = tagStateDeterminer.determineControlState();
    final tagBorderModifier = CarbonInputTagControlBorderModifier(context);
    final tagTextColorModifier = CarbonTagStyleModifier(context);
    final tagBackgroundColorModifier =
        CarbonInputTagControlBackgroundColorModifier(context);

    // The interactive wrapper is outside the skeleton layout.
    return IgnorePointer(
      ignoring: widget.skeleton || CarbonSkeletonProvider.isEnabledOf(context),
      child: _buildInputTag(
        context,
        tagBorderModifier,
        tagTextColorModifier,
        tagBackgroundColorModifier,
        tagState,
        isDisabled,
      ),
    );
  }

  Widget _buildInputTag(
    BuildContext context,
    CarbonInputTagControlBorderModifier tagBorderModifier,
    CarbonTagStyleModifier tagTextColorModifier,
    CarbonInputTagControlBackgroundColorModifier tagBgColorModifier,
    CarbonTagControlState tagState,
    bool isDisabled,
  ) {
    // Disable the outer InkWell and semantics for local or shared skeletons.
    final isSkeletonVisible =
        widget.skeleton || CarbonSkeletonProvider.isEnabledOf(context);
    final tagToken = CarbonTheme.of(context).componentsTokens(context).tag;
    final inputTagToken = CarbonTheme.of(
      context,
    ).componentsTokens(context).inputTag;
    final borderTokens = CarbonTheme.of(context).borderTokens;
    final l10n = CarbonLocalizations.of(context);

    return MergeSemantics(
      child: Semantics(
        enabled: isSkeletonVisible ? null : !isDisabled,
        container: true,
        button: isSkeletonVisible ? null : true,
        child: Material(
          color: ColorRawTokens.transparent,
          child: Container(
            constraints: BoxConstraints(
              minHeight: tagToken.sizeMinHeightInteractiveArea,
            ),
            child: InkWell(
              onTap: isSkeletonVisible
                  ? null
                  : () {
                      if (widget.onPressed != null) {
                        widget.onPressed!.call();
                        SemanticsService.announce(
                          l10n?.core_tag_tag_input_removed_a11y(widget.label) ??
                              '',
                          TextDirection.ltr,
                        );
                      }
                    },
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
                  if (_isFocused && !isSkeletonVisible)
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
                            color: CarbonTheme.of(
                              context,
                            ).colorScheme(context).borderFocus,
                            width: borderTokens.widthFocus,
                          ),
                          borderRadius: BorderRadius.circular(
                            tagToken.borderRadius + borderTokens.widthFocus,
                          ),
                        ),
                      ),
                    ),
                  Container(
                    decoration: BoxDecoration(
                      border: CarbonBorder().borderAll(
                        color: _isFocused
                            ? CarbonTheme.of(
                                context,
                              ).colorScheme(context).borderFocusInset
                            : ColorRawTokens.transparent,
                        width: inputTagToken.borderWidthDefaultInteraction,
                      ),
                      borderRadius: BorderRadius.circular(
                        tagToken.borderRadius,
                      ),
                    ),
                    child: CarbonSkeletonLayout(
                      visible: widget.skeleton,
                      hasSecurityMargin: false,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          tagToken.borderRadius,
                        ),
                      ),
                      content: (context) => _buildLayout(
                        context,
                        tagBorderModifier,
                        tagTextColorModifier,
                        tagBgColorModifier,
                        tagState,
                        isDisabled,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLayout(
    BuildContext context,
    CarbonInputTagControlBorderModifier tagBorderModifier,
    CarbonTagStyleModifier tagTextColorModifier,
    CarbonInputTagControlBackgroundColorModifier tagBgColorModifier,
    CarbonTagControlState tagState,
    bool isDisabled,
  ) {
    final tagToken = CarbonTheme.of(context).componentsTokens(context).tag;
    final typographyTokens = CarbonTheme.of(context).typographyTokens;

    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              border: tagBorderModifier.getBorder(tagState),
              borderRadius: BorderRadius.circular(tagToken.borderRadius),
            ),
          ),
        ),

        // Content (e.g., Row with icon and label)...
        ClipRRect(
          borderRadius: BorderRadius.circular(tagToken.borderRadius),
          child: Container(
            color: tagBgColorModifier.getBackgroundColor(tagState),
            padding: EdgeInsetsDirectional.only(
              top: tagToken.spacePaddingBlockDefault,
              bottom: tagToken.spacePaddingBlockDefault,
              start: tagToken.spacePaddingInlineDefault,
              end: tagToken.spacePaddingInlineAssetDefault,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    widget.label,
                    textAlign: TextAlign.center,
                    style: typographyTokens
                        .typeLabelModerateMedium(context)
                        .copyWith(
                          color: tagTextColorModifier.getTextColor(tagState),
                        ),
                  ),
                ),
                SizedBox(width: tagToken.spaceColumnGapDefault),
                Semantics(
                  container: true,
                  label: CarbonLocalizations.of(
                    context,
                  )?.core_inputTag_delete_a11y,
                  button: true,
                  child: SvgPicture.asset(
                    excludeFromSemantics: true,
                    width: tagToken.sizeAssetDefault,
                    height: tagToken.sizeAssetDefault,
                    AppAssets.icons.componentTagClose,
                    package: CarbonTheme.of(context).packageName,
                    fit: BoxFit.contain,
                    colorFilter: ColorFilter.mode(
                      CarbonInputTagControlIconColorModifier(
                        context,
                      ).getIconColor(tagState)!,
                      BlendMode.srcIn,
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
}
