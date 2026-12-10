/*
 * // Software Name: Carbon Design System Flutter
 * // SPDX-FileCopyrightText: Copyright (c) IBM Corp.
 * // SPDX-License-Identifier: Apache-2.0
 * //
 * // This software is distributed under the Apache-2.0 license,
 * // the text of which is available at https://www.apache.org/licenses/LICENSE-2.0
 * // or see the "LICENSE" file for more details.
 * //
 * // Software description: Flutter library of reusable graphical components
 * //
 */

/// {@category Link}
library;

import 'package:flutter/foundation.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';
import 'package:carbon_core/components/common/CarbonBorder.dart';
import 'package:carbon_core/components/common/carbon_icon.dart';
import 'package:carbon_core/components/control/internal/interaction/carbon_inherited_interaction_model.dart';
import 'package:carbon_core/components/link/internal/carbon_link_control_state.dart';
import 'package:carbon_core/components/link/internal/carbon_link_size_modifier.dart';
import 'package:carbon_core/components/link/internal/carbon_link_status_modifier.dart';
import 'package:carbon_core/components/link/internal/carbon_link_text_style_modifier.dart';
import 'package:carbon_core/components/skeleton/internal/carbon_skeleton_layout.dart';
import 'package:carbon_core/components/utilities/app_assets.dart';
import 'package:carbon_core/l10n/gen/carbon_localizations.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

///The [CarbonLinkLayout] defines the layout of the link's content.
///
/// This enum controls whether the link displays text, text and icon, previous or next.
@Deprecated(
  'CarbonLinkLayout is deprecated and will be removed in a future version. '
  'Use the dedicated CarbonLink.icon, CarbonLink.previous, CarbonLink.next constructors instead. '
  ' a new indicator added CarbonLink.external.',
)
enum CarbonLinkLayout { textOnly, textAndIcon, back, next }

/// @nodoc
/// this is an internal enum should not be exposed to the user
/// Represents the type of chevron displayed in an [CarbonLink].
enum CarbonLinkIndicator {
  /// Used for "backward" navigation. Positioned before the label, it features a "chevron left" icon, which is not customizable.
  previous,

  /// Used in a standard navigation context. Positioned after the label, it features a "chevron right" icon, which is not customizable.
  next,

  /// Used to navigate outside the current product, service or application. The external navigation indicator informs users that the destination belongs to another context.
  external,
}

/// The [CarbonLinkSize] defines the link's visual size.
enum CarbonLinkSize { defaultSize, small }

/// The [CarbonLinkDensity] defines the link's density
enum CarbonLinkDensity {
  /// This is the default density of the component, recommended for most interfaces and primary navigation contexts.
  ///
  /// This density which is used for the vast majority of applications, provides a comfortable touch target that meets accessibility recommendations.
  defaultDensity,

  /// Reduces the vertical footprint while preserving the same interaction and visual behavior.
  ///
  /// Use in dense layouts where space is limited and a smaller touch target is acceptable (desktop or pointer-based contexts).
  compact,
}

/// [Carbon Link design guidelines](https://r.orange.fr/r/S-carbon-doc-link)
///
/// **Reference design version : 2.4.0**
///
/// Link is a UI element that allows to navigate from one location to another, either within the same page
/// or across different pages in the same resource, or to an external resource. Link's primary function is navigation
/// and it communicates its interactive nature visually and semantically.
///
///
/// parameters :
/// - [size] : The size of the link, [CarbonLinkSize] such as small or default, to fit various visual needs.
/// - [density] : The density of the link, [CarbonLinkDensity] such as compact or default.
/// - [label] : A text to display in link component.
/// - [icon] : An optional [CarbonIcon] to display within the link (used with [CarbonLink.icon]).
/// - [onPressed]: Callback invoked when the link is clicked.
/// - [skeleton]: Whether to display a skeleton in place of the link.
///
/// [CarbonLink] provides a dedicated named constructor for every supported variant:
/// - The default (unnamed) constructor renders a text-only link.
/// - [CarbonLink.icon] renders a label with a custom icon.
/// - [CarbonLink.previous] renders a "backward" navigation link with a leading chevron.
/// - [CarbonLink.next] renders a "forward" navigation link with a trailing chevron.
/// - [CarbonLink.external] renders a link navigating outside the current context, with a trailing indicator.
///
/// ### You can use [CarbonLink] component in your project, customizing parameters as needed :
///
/// ### Small Text only :
///
/// This is the default layout of the component.
///
/// ```dart
/// CarbonLink(
///       label: 'Label',
///       size: CarbonLinkSize.small,
///       onPressed: () {}
///     );
/// ```
///
/// ### Link with Icon :
///
/// Creates an [CarbonLink] displaying its [label] alongside a custom [icon].
///
/// ```dart
/// CarbonLink.icon(
///       label: 'Label',
///       icon: CarbonIcon('assets/ic_heart.svg'),
///       onPressed: () {}
///     );
/// ```
///
/// ### Next :
///
/// Creates an [CarbonLink] used for standard navigation, displaying a
/// trailing chevron after the [label].
///
/// ```dart
/// CarbonLink.next(
///       label: 'Label',
///       onPressed: () {}
///     );
/// ```
///
/// ### Previous :
///
/// Creates an [CarbonLink] used for "backward" navigation, displaying a
/// leading chevron before the [label].
/// ```dart
/// CarbonLink.previous(
///       label: 'Label',
///       onPressed: () {}
///     );
/// ```
///
/// ### External :
///
/// Creates an [CarbonLink] used to navigate outside the current product, service or application.
/// The external navigation indicator informs users that the destination belongs to another context.
///
/// ```dart
/// CarbonLink.external(
///       label: 'Label',
///       onPressed: () {}
///     );
/// ```
///
/// ### Compact density link :
///
/// Reduces the link's minimum height and block padding, useful in dense layouts.
///
/// ```dart
/// CarbonLink(
///       label: 'Label',
///       density: CarbonLinkDensity.compact,
///       onPressed: () {}
///     );
/// ```
///
/// ### Link with Skeleton :
///
/// Displays a skeleton in place of the link while its content is loading.
///
/// ```dart
/// CarbonLink(
///       label: 'Label',
///       onPressed: () {},
///       skeleton: true,
///     );
/// ```
///
///
class CarbonLink extends StatefulWidget {
  final String label;
  @Deprecated(
    'This parameter is deprecated and will be removed in a future version. Use the dedicated CarbonLink.icon constructor instead with new object CarbonIcon.',
  )
  final CarbonIcon? icon;
  @Deprecated(
    'CarbonLinkLayout is deprecated and will be removed in a future version. '
    'Use the dedicated CarbonLink.icon, CarbonLink.previous, CarbonLink.next or '
    'CarbonLink.external constructors instead.',
  )
  final CarbonLinkLayout layout;
  final CarbonLinkSize size;
  final CarbonLinkDensity density;
  final VoidCallback? onPressed;

  /// Whether to display the link's skeleton.
  final bool skeleton;

  final CarbonLinkIndicator? _indicator;

  /// Creates a text-only [CarbonLink].
  ///
  /// - [label] : The text displayed by the link. Required, non-empty; wraps
  ///   onto multiple lines automatically if it doesn't fit the available width.
  /// - [layout] : Deprecated `CarbonLinkLayout` (`textOnly`, `textAndIcon`,
  ///   `back`, `next`). Use [CarbonLink.icon], [CarbonLink.previous], [CarbonLink.next]
  ///   or [CarbonLink.external] instead. Defaults to [CarbonLinkLayout.textOnly].
  /// - [size] : The size of the link, [CarbonLinkSize.defaultSize] or
  ///   [CarbonLinkSize.small], controlling text style and touch target dimensions.
  ///   Defaults to [CarbonLinkSize.defaultSize].
  /// - [density] : The density of the link, [CarbonLinkDensity.defaultDensity]
  ///   or [CarbonLinkDensity.compact], controlling the minimum height and block
  ///   padding. Defaults to [CarbonLinkDensity.defaultDensity].
  /// - [onPressed] : Callback invoked when the link is tapped or activated
  ///   (keyboard/screen reader). When `null`, the link is rendered and
  ///   announced as disabled and cannot receive focus.
  /// - [icon] : Deprecated [CarbonIcon] used to display a custom icon
  ///   alongside the [label] when combined with `layout: CarbonLinkLayout.textAndIcon`.
  ///   Use [CarbonLink.icon] instead.
  const CarbonLink({
    super.key,
    required this.label,
    @Deprecated(
      'This parameter is deprecated and will be removed in a future version. Use the dedicated CarbonLink.icon constructor instead with new object CarbonIcon.',
    )
    this.icon,
    @Deprecated(
      'CarbonLinkLayout is deprecated and will be removed in a future version. '
      'Use the dedicated CarbonLink.icon, CarbonLink.previous, CarbonLink.next or '
      'CarbonLink.external constructors instead.',
    )
    this.layout = CarbonLinkLayout.textOnly,
    this.size = CarbonLinkSize.defaultSize,
    this.density = CarbonLinkDensity.defaultDensity,
    this.onPressed,
    this.skeleton = false,
  }) : _indicator = null;

  /// Creates an [CarbonLink] displaying its [label] alongside a custom [icon].
  ///
  /// - [key] : Controls how one widget replaces another widget in the tree.
  /// - [label] : The text displayed by the link. Required, non-empty; wraps
  ///   onto multiple lines automatically if it doesn't fit the available width.
  /// - [icon] : Icon displayed in the link that can be used to indicate the destination or type of content being referenced.
  ///   displayed alongside the [label]. Its size automatically adapts to [size]. Its [CarbonIcon.tinted]
  ///   property controls whether the icon is tinted with the theme color (defaults to `true`);
  ///   set it to `false` to keep the icon's original colors (e.g. for multi-color or brand icons), in
  ///   that case ensure sufficient contrast with the background for accessibility reasons.
  /// - [size] : The size of the link, [CarbonLinkSize.defaultSize] or
  ///   [CarbonLinkSize.small], controlling text style, icon size and touch
  ///   target dimensions. Defaults to [CarbonLinkSize.defaultSize].
  /// - [density] : The density of the link, [CarbonLinkDensity.defaultDensity]
  ///   or [CarbonLinkDensity.compact], controlling the minimum height and block
  ///   padding. Defaults to [CarbonLinkDensity.defaultDensity].
  /// - [onPressed] : Callback invoked when the link is tapped or activated
  ///   (keyboard/screen reader). When `null`, the link is rendered and
  ///   announced as disabled and cannot receive focus.
  const CarbonLink.icon({
    super.key,
    required this.label,
    required this.icon,
    this.size = CarbonLinkSize.defaultSize,
    this.density = CarbonLinkDensity.defaultDensity,
    this.onPressed,
    this.skeleton = false,
  }) : _indicator = null,
       layout = CarbonLinkLayout.textAndIcon;

  /// Creates an [CarbonLink] used for "backward" navigation, displaying a
  /// leading chevron before the [label].
  ///
  /// - [key] : Controls how one widget replaces another widget in the tree.
  /// - [label] : The text displayed by the link. Required, non-empty; wraps
  ///   onto multiple lines automatically if it doesn't fit the available width.
  /// - [size] : The size of the link, [CarbonLinkSize.defaultSize] or
  ///   [CarbonLinkSize.small], controlling text style, chevron size and touch
  ///   target dimensions. Defaults to [CarbonLinkSize.defaultSize].
  /// - [density] : The density of the link, [CarbonLinkDensity.defaultDensity]
  ///   or [CarbonLinkDensity.compact], controlling the minimum height and block
  ///   padding. Defaults to [CarbonLinkDensity.defaultDensity].
  /// - [onPressed] : Callback invoked when the link is tapped or activated
  ///   (keyboard/screen reader), typically to navigate back. When `null`,
  ///   the link is rendered and announced as disabled and cannot receive focus.
  ///
  /// The leading chevron icon is fixed and cannot be customized (unlike
  /// [CarbonLink.icon]).
  const CarbonLink.previous({
    super.key,
    required this.label,
    this.size = CarbonLinkSize.defaultSize,
    this.density = CarbonLinkDensity.defaultDensity,
    this.onPressed,
    this.skeleton = false,
  }) : icon = null,
       _indicator = CarbonLinkIndicator.previous,
       layout = CarbonLinkLayout.back;

  /// Creates an [CarbonLink] used for standard navigation, displaying a
  /// trailing chevron after the [label].
  ///
  /// - [key] : Controls how one widget replaces another widget in the tree.
  /// - [label] : The text displayed by the link. Required, non-empty; wraps
  ///   onto multiple lines automatically if it doesn't fit the available width.
  /// - [size] : The size of the link, [CarbonLinkSize.defaultSize] or
  ///   [CarbonLinkSize.small], controlling text style, chevron size and touch
  ///   target dimensions. Defaults to [CarbonLinkSize.defaultSize].
  /// - [density] : The density of the link, [CarbonLinkDensity.defaultDensity]
  ///   or [CarbonLinkDensity.compact], controlling the minimum height and block
  ///   padding. Defaults to [CarbonLinkDensity.defaultDensity].
  /// - [onPressed] : Callback invoked when the link is tapped or activated
  ///   (keyboard/screen reader), typically to navigate forward. When `null`,
  ///   the link is rendered and announced as disabled and cannot receive focus.
  ///
  /// The trailing chevron icon is fixed and cannot be customized (unlike
  /// [CarbonLink.icon]).
  const CarbonLink.next({
    super.key,
    required this.label,
    this.size = CarbonLinkSize.defaultSize,
    this.density = CarbonLinkDensity.defaultDensity,
    this.onPressed,
    this.skeleton = false,
  }) : icon = null,
       _indicator = CarbonLinkIndicator.next,
       layout = CarbonLinkLayout.next;

  /// Creates an [CarbonLink] navigating outside the current product, service or
  /// application, displaying a trailing external indicator after the [label].
  ///
  /// - [key] : Controls how one widget replaces another widget in the tree.
  /// - [label] : The text displayed by the link. Required, non-empty; wraps
  ///   onto multiple lines automatically if it doesn't fit the available width.
  /// - [size] : The size of the link, [CarbonLinkSize.defaultSize] or
  ///   [CarbonLinkSize.small], controlling text style, indicator size and touch
  ///   target dimensions. Defaults to [CarbonLinkSize.defaultSize].
  /// - [density] : The density of the link, [CarbonLinkDensity.defaultDensity]
  ///   or [CarbonLinkDensity.compact], controlling the minimum height and block
  ///   padding. Defaults to [CarbonLinkDensity.defaultDensity].
  /// - [onPressed] : Callback invoked when the link is tapped or activated
  ///   (keyboard/screen reader), typically to open the external destination.
  ///   When `null`, the link is rendered and announced as disabled and
  ///   cannot receive focus.
  ///
  /// The trailing external icon informs users that the destination belongs
  /// to another context; it is fixed and cannot be customized (unlike
  /// [CarbonLink.icon]).
  const CarbonLink.external({
    super.key,
    required this.label,
    this.size = CarbonLinkSize.defaultSize,
    this.density = CarbonLinkDensity.defaultDensity,
    this.onPressed,
    this.skeleton = false,
  }) : icon = null,
       _indicator = CarbonLinkIndicator.external,
       layout = CarbonLinkLayout.next;

  @override
  State<CarbonLink> createState() => _CarbonLinkState();
}

class _CarbonLinkState extends State<CarbonLink> {
  late FocusNode _focusNode;
  bool _isHovered = false;
  bool _isFocused = false;
  bool _isPressed = false;

  /// Initializes the focus node, listening for focus changes.
  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode()
      ..addListener(() => _handleFocusChange(_focusNode.hasFocus));
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  /// Updates [_isFocused] based on the focus node state, and forces it back
  /// to `false` when the link is disabled (no [CarbonLink.onPressed] callback).
  void _handleFocusChange(bool focus) {
    if (widget.onPressed == null) _isFocused = false;
    setState(() => _isFocused = focus);
  }

  /// Builds the link's inner content (label plus, depending on the variant,
  /// a leading or trailing icon/chevron), dispatching to the right layout
  /// helper based on the resolved indicator/layout for this [widget].
  Widget _buildLinkContent(BuildContext context) {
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

    final linkStateDeterminer = CarbonLinkControlStateDeterminer(
      enabled: !isDisabled,
      isPressed: _isPressed || isPressed,
      isHovered: isHovered || _isHovered,
      isFocused: _isFocused,
    );

    final linkControlState = linkStateDeterminer.determineControlState();
    final linkStatusModifier = CarbonLinkStatusModifier(context);
    final linkSizeModifier = CarbonLinkSizeModifier(context);
    final linkTextStyleModifier = CarbonLinkTextStyleModifier(context);

    //case link with text only
    if (widget._indicator == null &&
        widget.icon == null &&
        widget.layout == CarbonLinkLayout.textOnly) {
      return _buildLabelText(
        linkControlState,
        linkStatusModifier,
        linkTextStyleModifier,
      );
      //case link with text and icon
    } else if ((widget._indicator == null && widget.icon != null) ||
        (widget._indicator != null &&
            widget._indicator == CarbonLinkIndicator.previous)) {
      return _buildTextIconOrPreviousContent(
        linkControlState,
        linkStatusModifier,
        linkTextStyleModifier,
        linkSizeModifier,
      );
    } else if (widget._indicator != null &&
        widget._indicator != CarbonLinkIndicator.previous) {
      return _getNextOrExternalContent(
        linkControlState,
        linkStatusModifier,
        linkTextStyleModifier,
        linkSizeModifier,
      );
      //deprecated enum , will be removed
    } else {
      switch (widget.layout) {
        case CarbonLinkLayout.textOnly:
          return _buildLabelText(
            linkControlState,
            linkStatusModifier,
            linkTextStyleModifier,
          );
        case CarbonLinkLayout.next:
          return _getNextOrExternalContent(
            linkControlState,
            linkStatusModifier,
            linkTextStyleModifier,
            linkSizeModifier,
          );
        case CarbonLinkLayout.back:
        case CarbonLinkLayout.textAndIcon:
          return _buildTextIconOrPreviousContent(
            linkControlState,
            linkStatusModifier,
            linkTextStyleModifier,
            linkSizeModifier,
          );
      }
    }
  }

  /// Builds the [CarbonLink] widget tree: wraps [_buildLinkContent] with
  /// accessibility [Semantics] (link role/state) and the interactive
  /// container (focus, hover, press handling and constraints).
  @override
  Widget build(BuildContext context) {
    final isDisabled = widget.onPressed == null;
    final linkSizeModifier = CarbonLinkSizeModifier(context);

    return CarbonSkeletonLayout(
      visible: widget.skeleton,
      hasSecurityMargin: false,

      /// Builds the main link container with proper constraints
      content: (context) => Semantics(
        enabled: !isDisabled,
        link: true,
        // the link role is not read by talkback so we define it in value
        value: defaultTargetPlatform == TargetPlatform.android
            ? CarbonLocalizations.of(context)?.core_link_trait_a11y
            : null,
        child: _buildLinkContainer(
          context,
          child: _buildLinkContent(context),
          linkSizeModifier: linkSizeModifier,
          isDisabled: isDisabled,
        ),
      ),
    );
  }

  /// Returns the [Text] widget shared by every layout, applying the
  /// appropriate text style, color and decoration based on the link state.
  Widget _buildLabelText(
    CarbonLinkControlState linkControlState,
    CarbonLinkStatusModifier linkStatusModifier,
    CarbonLinkTextStyleModifier linkTextStyleModifier,
  ) {
    final textAndIconColor = linkStatusModifier.getTextAndIconColor(
      linkControlState,
    );
    return Text(
      widget.label,
      textAlign: TextAlign.start,
      style: linkTextStyleModifier
          .buildLinkTextStyle(size: widget.size)
          .copyWith(
            color: textAndIconColor,
            decoration: linkTextStyleModifier.getTextDecorationStatus(
              linkControlState,
              (widget._indicator == null && widget.icon == null) ||
                  widget.layout == CarbonLinkLayout.textOnly,
            ),
            decorationColor: textAndIconColor,
          ),
    );
  }

  /// Returns a [Text.rich] for a link with `next`/`external` layout, with the
  /// chevron or external indicator inlined right after the last character of
  /// the [label] (as a [WidgetSpan]), so it naturally follows the text flow
  /// even when the label wraps onto several lines, instead of being pinned
  /// to a fixed trailing column.
  Widget _getNextOrExternalContent(
    CarbonLinkControlState linkControlState,
    CarbonLinkStatusModifier linkStatusModifier,
    CarbonLinkTextStyleModifier linkTextStyleModifier,
    CarbonLinkSizeModifier linkSizeModifier,
  ) {
    final textAndIconColor = linkStatusModifier.getTextAndIconColor(
      linkControlState,
    );
    final textStyle = linkTextStyleModifier
        .buildLinkTextStyle(size: widget.size)
        .copyWith(
          color: textAndIconColor,
          decoration: linkTextStyleModifier.getTextDecorationStatus(
            linkControlState,
            false,
          ),
          decorationColor: textAndIconColor,
        );
    final columnGap = linkSizeModifier.getSizeColumnGap(
      widget.size,
      widget.layout,
      widget._indicator,
      widget.icon?.assetsName,
    )!;

    // A WidgetSpan is laid out as an independent replacement object, so a
    // word joiner between the label text and the icon is not enough to
    // prevent a line break between them. Instead, the last word of the
    // label is bundled together with the icon inside a single WidgetSpan
    // (as an inline Row), so they always stay on the same line and wrap
    // together as one atomic unit.
    final label = widget.label;
    final lastSpaceIndex = label.lastIndexOf(' ');
    final leadingText = lastSpaceIndex == -1
        ? ''
        : label.substring(0, lastSpaceIndex + 1);
    final lastWord = lastSpaceIndex == -1
        ? label
        : label.substring(lastSpaceIndex + 1);

    return Text.rich(
      textAlign: TextAlign.start,
      TextSpan(
        style: textStyle,
        children: [
          if (leadingText.isNotEmpty) TextSpan(text: leadingText),
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(lastWord, style: textStyle),
                Padding(
                  padding: EdgeInsetsDirectional.only(start: columnGap),
                  child: _buildIcon(
                    context,
                    widget.icon?.assetsName,
                    linkControlState,
                    widget.layout,
                    widget.size,
                    widget._indicator,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Returns a Row widget for a link with `textAndIcon` or `back` layout,
  /// including the icon and label, properly aligned and spaced.
  Widget _buildTextIconOrPreviousContent(
    CarbonLinkControlState linkControlState,
    CarbonLinkStatusModifier linkStatusModifier,
    CarbonLinkTextStyleModifier linkTextStyleModifier,
    CarbonLinkSizeModifier linkSizeModifier,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: linkSizeModifier.getSizeColumnGap(
        widget.size,
        widget.layout,
        widget._indicator,
        widget.icon?.assetsName,
      )!,
      children: [
        if (widget.layout == CarbonLinkLayout.back ||
            widget.layout == CarbonLinkLayout.textAndIcon ||
            widget._indicator == CarbonLinkIndicator.previous ||
            widget.icon != null)
          _buildIcon(
            context,
            widget.icon?.assetsName,
            linkControlState,
            widget.layout,
            widget.size,
            widget._indicator,
          ),
        Flexible(
          child: _buildLabelText(
            linkControlState,
            linkStatusModifier,
            linkTextStyleModifier,
          ),
        ),
      ],
    );
  }

  /// Wraps [child] in a sized/padded [Container] with an [InkWell] handling
  /// tap, hover and press interactions, and draws the focus border(s) when
  /// the link is focused.
  Widget _buildLinkContainer(
    BuildContext context, {
    required Widget child,
    required CarbonLinkSizeModifier linkSizeModifier,
    required bool isDisabled,
  }) {
    final minHeightAndWidth = linkSizeModifier.getMinWidthAndHeight(
      widget.size,
      widget.density,
    );

    final theme = CarbonTheme.of(context);
    final colorScheme = theme.colorScheme(context);
    final borderTokens = theme.borderTokens;

    return _isFocused
        ? Stack(
            clipBehavior: Clip
                .none, // Allows the border to overflow slightly if necessary.
            alignment: Alignment.center,
            children: [
              Container(
                constraints: BoxConstraints(
                  minHeight:
                      minHeightAndWidth[CarbonLinkDimensions.height.name]!,
                  minWidth: minHeightAndWidth[CarbonLinkDimensions.width.name]!,
                ),
                padding: linkSizeModifier.getPadding(
                  widget.size,
                  widget.density,
                ),
                decoration: BoxDecoration(
                  border: CarbonBorder().borderAll(
                    width: borderTokens.widthFocusInset,
                    color: colorScheme.borderFocusInset,
                  ),
                ),
                child: InkWell(
                  onTap: widget.onPressed,
                  focusNode: _focusNode,
                  canRequestFocus: !isDisabled,
                  splashColor: ColorRawTokens.transparent,
                  highlightColor: ColorRawTokens.transparent,
                  focusColor: ColorRawTokens.transparent,
                  hoverColor: ColorRawTokens.transparent,
                  onHover: (hovering) {
                    if (!isDisabled) setState(() => _isHovered = hovering);
                  },
                  onHighlightChanged: (highlighted) {
                    if (!isDisabled) setState(() => _isPressed = highlighted);
                  },
                  child: Stack(clipBehavior: Clip.none, children: [child]),
                ),
              ),
              // The focus border, drawn on top.
              // IgnorePointer prevents this border from intercepting clicks.
              Positioned.fill(
                //the focus border should be outside
                left: -borderTokens.widthFocus / 2,
                right: -borderTokens.widthFocus / 2,
                bottom: -borderTokens.widthFocus / 2,
                top: -borderTokens.widthFocus / 2,
                child: IgnorePointer(
                  child: Container(
                    decoration: BoxDecoration(
                      border: CarbonBorder().borderAll(
                        color: colorScheme.borderFocus,
                        width: borderTokens.widthFocus / 2,
                      ),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        border: CarbonBorder().borderAll(
                          color: colorScheme.borderFocusInset,
                          width: borderTokens.widthFocusInset,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          )
        : Container(
            constraints: BoxConstraints(
              minHeight: minHeightAndWidth[CarbonLinkDimensions.height.name]!,
              minWidth: minHeightAndWidth[CarbonLinkDimensions.width.name]!,
            ),
            padding: linkSizeModifier.getPadding(widget.size, widget.density),
            child: InkWell(
              onTap: widget.onPressed,
              focusNode: _focusNode,
              canRequestFocus: !isDisabled,
              splashColor: ColorRawTokens.transparent,
              highlightColor: ColorRawTokens.transparent,
              focusColor: ColorRawTokens.transparent,
              hoverColor: ColorRawTokens.transparent,
              onHover: (hovering) {
                if (!isDisabled) setState(() => _isHovered = hovering);
              },
              onHighlightChanged: (highlighted) {
                if (!isDisabled) setState(() => _isPressed = highlighted);
              },
              child: Stack(clipBehavior: Clip.none, children: [child]),
            ),
          );
  }

  /// Renders the icon/chevron as an [SvgPicture], resolving its asset via
  /// [_getIcon] when no custom [assetName] is provided, and applying a
  /// tint color unless the custom icon's [CarbonIcon.tinted] is `false`.
  ///
  /// The next/previous/external chevron is scaled with the system text
  /// scale factor, clamped between `1.0×` and `2.0×`, so it stays legible
  /// when the user increases the system font size.
  Widget _buildIcon(
    BuildContext context,
    String? assetName,
    CarbonLinkControlState controlItemState,
    CarbonLinkLayout layout,
    CarbonLinkSize size,
    CarbonLinkIndicator? indicator,
  ) {
    final statusModifier = CarbonLinkStatusModifier(context);
    final sizeModifier = CarbonLinkSizeModifier(context);
    final iconSize = sizeModifier.getIconSize(size);
    final isIcon = assetName != null || layout == CarbonLinkLayout.textAndIcon;

    final baseWidth = iconSize[CarbonLinkDimensions.width.name];
    final baseHeight = iconSize[CarbonLinkDimensions.height.name];
    // Only the chevron (next/previous/external) grows with the text scale,
    // the custom "textAndIcon" icon keeps its fixed token size.
    final textScaleFactor = MediaQuery.textScalerOf(context)
        .scale(1.0)
        .clamp(1.0, 2.0);
    final scaledWidth = !isIcon && baseWidth != null
        ? baseWidth * textScaleFactor
        : baseWidth;
    final scaledHeight = !isIcon && baseHeight != null
        ? baseHeight * textScaleFactor
        : baseHeight;

    final svgIcon = SvgPicture.asset(
      excludeFromSemantics: true,
      assetName ?? _getIcon(layout, indicator)!,
      package: assetName == null ? CarbonTheme.of(context).packageName : null,
      width: scaledWidth,
      height: scaledHeight,
      fit: BoxFit.contain,
      colorFilter:
          assetName != null && widget.icon != null && !widget.icon!.tinted
          ? null
          : ColorFilter.mode(
              !isIcon
                  ? statusModifier.getArrowColor(controlItemState)
                  : statusModifier.getTextAndIconColor(controlItemState),
              BlendMode.srcIn,
            ),
      matchTextDirection: true,
    );

    return Container(
      color: widget.icon != null && widget.icon!.tinted
          ? null
          : widget.icon?.backgroundColor,

      child: svgIcon,
    );
  }

  /// Return the icon based on link layout
  String? _getIcon(CarbonLinkLayout layout, CarbonLinkIndicator? indicator) {
    //new API
    if (indicator != null) {
      switch (indicator) {
        case CarbonLinkIndicator.next:
          return AppAssets.icons.componentLinkNext;
        case CarbonLinkIndicator.previous:
          return AppAssets.icons.componentLinkPrevious;
        case CarbonLinkIndicator.external:
          return AppAssets.icons.componentLinkExternal;
      }
    }
    //old API
    switch (layout) {
      case CarbonLinkLayout.textOnly:
        throw UnimplementedError("Error status for textOnly is not relevant");
      case CarbonLinkLayout.textAndIcon:
        throw UnimplementedError(
          "Error status for textAndIcon is not relevant",
        ); // it will be implemented from user
      case CarbonLinkLayout.next:
        return AppAssets.icons.componentLinkNext;
      case CarbonLinkLayout.back:
        return AppAssets.icons.componentLinkPrevious;
    }
  }
}
