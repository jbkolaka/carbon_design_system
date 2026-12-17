/*
 * // Software Name: Carbon Design System Flutter
 * // SPDX-FileCopyrightText: Copyright (c) IBM Corp.
 * // SPDX-License-Identifier: Apache-2.0
 *
 * // This software is distributed under the Apache-2.0 license,
 * // the text of which is available at https://www.apache.org/licenses/LICENSE-2.0
 * // or see the "LICENSE" file for more details.
 *
 * // Software description: Flutter library of reusable graphical components
 *
 */

/// {@category List item}
library;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:carbon_core/components/common/carbon_icon_status.dart';
import 'package:carbon_core/components/list_item/internal/carbon_list_item_asset_builder.dart';
import 'package:carbon_core/components/list_item/internal/carbon_list_item_background_modifier.dart';
import 'package:carbon_core/components/list_item/internal/carbon_list_item_foreground_modifier.dart';
import 'package:carbon_core/components/list_item/internal/carbon_list_item_state.dart';
import 'package:carbon_core/components/list_item/internal/carbon_list_item_types.dart';
import 'package:carbon_core/components/list_item/leading/carbon_list_item_leading.dart';
import 'package:carbon_core/components/list_item/trailing/carbon_list_item_trailing.dart';
import 'package:carbon_core/components/skeleton/internal/carbon_skeleton_layout.dart';
import 'package:carbon_core/components/utilities/app_assets.dart';
import 'package:carbon_core/l10n/gen/carbon_localizations.dart';
import 'package:carbon_theme_contract/config/carbon_theme_config_model.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_theme_contract/theme/scheme/color/carbon_color_scheme.dart';
import 'package:carbon_theme_contract/theme/scheme/typography/carbon_typography.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_listItem_tokens.dart';

// ---------------------------------------------------------------------------
// Size & alignment
// ---------------------------------------------------------------------------

// TODO[v1.0]: Uncomment when flag support is implemented.
// Flag width is fixed until a dedicated size token is available.
// const _kFlagWidth = 26.8;

/// Represents the size of an [CarbonListItem].
enum CarbonListItemSize {
  /// Standard size with default minimum height and padding.
  ///
  /// (`default` is a reserved keyword in Dart, so we use `defaultSize`.)
  defaultSize,

  /// Compact size with reduced minimum height and padding.
  smallSize,
}

/// Vertical alignment of content inside an [CarbonListItem].
enum CarbonListItemContentAlignment {
  /// Content is vertically centered within the row.
  center,

  /// Content is aligned to the top of the row.
  top,
}

// ---------------------------------------------------------------------------
// Defaults
// ---------------------------------------------------------------------------

/// Default values for [CarbonListItem] constructor parameters.
class CarbonListItemDefaults {
  CarbonListItemDefaults._();

  /// Default content alignment.
  static const contentAlignment = CarbonListItemContentAlignment.center;

  /// Default navigation indicator (chevron pointing right).
  static const CarbonListItemIndicator indicator =
      CarbonListItemIndicatorNext();
}

// ---------------------------------------------------------------------------
// Widget
// ---------------------------------------------------------------------------

/// [Carbon Static List Item Design Guidelines](https://r.orange.fr/r/S-carbon-doc-static-list-item)
///
/// [Carbon Navigation List Item Design Guidelines](https://r.orange.fr/r/S-carbon-doc-navigation-list-item)
///
///
/// **Reference design version : 0.3.0**
///
/// List item is a UI element that displays a row of information within a list.
/// It mirrors Flutter's [ListTile] spirit — leading / label / trailing — but uses
/// Carbon design tokens, interaction states and an optional navigation indicator.
///
/// A list item can be static (read-only) or interactive (navigation). The item
/// adapts its visual appearance according to hover, pressed and disabled states.
///
/// ---
/// ## Variants
///
/// - **Static** — no [onTap], displays read-only information. No interaction states.
/// - **Navigation** — provide [onTap] to make the item interactive. The entire item
///   acts as a single link target and supports the following interaction states:
///   - **Enabled** — default state; the item is available for navigation.
///   - **Hover** — visual feedback when a pointer is over the item. Does not
///     move content, change dimensions, or reveal hidden information.
///   - **Focus** — keyboard focus indicator drawn around the complete navigation
///     target (background + border ring via [actionSupportFocus] / [actionFocus]).
///   - **Pressed** — temporary state while the item is being activated, applied
///     to the entire navigation target.
///
/// ---
/// ## Parameters
///
/// - [label]: The mandatory main text displayed in the center column.
/// - [size]: Size variant ([CarbonListItemSize.defaultSize] or [CarbonListItemSize.smallSize]).
/// - [contentAlignment]: Vertical alignment of all slots within the row ([CarbonListItemContentAlignment]).
/// - [overline]: Optional text displayed above [label] in a smaller, muted style.
/// - [extraLabel]: Optional strong label displayed between [label] and [description].
/// - [description]: Optional secondary text displayed below [label] / [extraLabel].
/// - [labelContent]: Optional fully custom label widget replacing [label],
///   available through the [CarbonListItem.labelContent] constructor. Use it for
///   custom primary content not supported by the standard text properties;
///   no default padding is applied.
/// - [belowTextContent]: Optional fully custom content displayed right after
///   [description] inside the center text column; no default padding is
///   applied.
/// - [bottomContent]: Optional fully custom content displayed below the main
///   row, full-width, inside the item's background/border area. Use it when
///   the information cannot be clearly represented by [description] or
///   [helperText].
/// - [leading]: Optional content at the start of the row (icon, image, avatar, flag …).
/// - [trailing]: Optional content at the end of the row (icon, image, text, badge, tag …).
/// - [divider]: Whether a horizontal divider is drawn below the item. Defaults to `true`.
/// - [background]: Whether the item has a persistent background color. Defaults to `false`.
///   Set to `true` when the item should keep a filled surface even when idle.
/// - [decoration]: Optional explicit decoration override. When provided, it takes
///   precedence over the legacy [background] / [divider] mapping.
/// - [helperText]: Optional helper text displayed below the row (and below the divider).
/// - [boldLabel]: Whether [label] is rendered in bold. Defaults to `false`.
/// - [enable]: Whether the item is interactive. When `false`, all content is rendered
///   in its disabled appearance and [onTap] is ignored. Defaults to `true`.
/// - [onTap]: Callback invoked when the item is tapped. When non-null the item becomes
///   a **navigation item** — it gains an [indicator] and forwards taps.
/// - [indicator]: Navigation indicator shown when [onTap] is provided.
///   Defaults to [CarbonListItemDefaults.indicator] (chevron pointing right).
/// - [card]: Whether the item should use the card decoration and rounded shape.
///   Defaults to `false`.
/// - [edgeToEdge]: Whether the item spans the full width using the grid margin
///   instead of the component inline padding. Defaults to `true`.
/// - [skeleton]: Whether to display the list item's skeleton.
///
/// ### Usage Example
///
/// ```dart
/// // Static list item with a leading icon
/// CarbonListItem(
///   label: 'Title',
///   description: 'Secondary text',
///   leading: CarbonListItemLeadingIcon(Neutral(icon: 'assets/icons/star.svg')),
///   background: true,
/// );
///
/// // Navigation list item (chevron displayed automatically)
/// CarbonListItem(
///   label: 'Navigate',
///   onTap: () => Navigator.of(context).push(…),
/// );
///
/// // List item with overline, extra label and trailing text
/// CarbonListItem(
///   label: 'Main label',
///   overline: 'Category',
///   extraLabel: 'Strong info',
///   description: 'Additional detail',
///   trailing: CarbonListItemTrailingText(
///     CarbonListItemTrailingLabel('99€'),
///   ),
/// );
///
/// // Disabled list item
/// CarbonListItem(
///   label: 'Unavailable',
///   enable: false,
/// );
///
/// // List item with an image loaded from the network and a custom
/// // placeholder shown while loading (and if loading fails)
/// CarbonListItem(
///   label: 'Product',
///   leading: CarbonListItemLeadingImage.provider(
///     provider: NetworkImage('https://example.com/photo.jpg'),
///     semanticsLabel: 'Product photo',
///     placeholder: Image.asset('assets/placeholder.jpg'),
///   ),
/// );
/// ```
class CarbonListItem extends StatefulWidget {
  /// The main label displayed in the center column.
  ///
  /// Mutually exclusive with [labelContent] — use [CarbonListItem.labelContent]
  /// to render fully custom content instead of a plain text label.
  final String? label;

  /// Fully custom content rendered in place of [label], available only via
  /// the [CarbonListItem.labelContent] constructor.
  ///
  /// Use it for custom primary content such as: a product-specific text
  /// arrangement, or a combination of text elements not supported by the
  /// standard text properties.
  ///
  /// No default padding is applied; provide your own padding if needed.
  ///
  /// The builder receives the current [CarbonListItemControlState].
  final Widget Function(BuildContext context, CarbonListItemControlState state)?
  labelContent;

  /// Size variant. Defaults to [CarbonListItemSize.defaultSize].
  final CarbonListItemSize size;

  /// Vertical alignment of all slots. Defaults to [CarbonListItemContentAlignment.center].
  final CarbonListItemContentAlignment contentAlignment;

  /// Optional text displayed above [label] in a smaller, muted style.
  final String? overline;

  /// Optional strong accompanying label displayed between [label] and [description].
  final String? extraLabel;

  /// Optional secondary text displayed below [label] / [extraLabel].
  final String? description;

  /// Optional fully custom content displayed right after [description], inside
  /// the center text column, between [leading] and [trailing].
  ///
  /// No default padding is applied; provide your own padding if needed.
  ///
  /// The builder receives the current [CarbonListItemControlState].
  final Widget Function(BuildContext context, CarbonListItemControlState state)?
  belowTextContent;

  /// Optional content at the start of the row (icon, image, avatar, flag …).
  final CarbonListItemLeading? leading;

  /// Optional content at the end of the row (icon, image, text, badge, tag …).
  final CarbonListItemTrailing? trailing;

  /// Optional fully custom content displayed below the main row, full-width,
  /// but still inside the item's background/border area.
  ///
  /// Use it when the information cannot be clearly represented by the standard
  /// [description] or [helperText] parameters.
  ///
  /// The builder receives the current [CarbonListItemControlState].
  final Widget Function(BuildContext context, CarbonListItemControlState state)?
  bottomContent;

  /// Whether a horizontal divider is drawn below the item. Defaults to `true`.
  final bool divider;

  /// Whether the item has a persistent background color. Defaults to `false`.
  ///
  /// Set to `true` for static (non-clickable) items when a filled surface is desired.
  final bool background;

  /// Optional explicit decoration override.
  ///
  /// When provided, it takes precedence over the legacy [background] / [divider]
  /// mapping used by list items.
  final CarbonListItemDecoration? decoration;

  /// Optional helper text displayed below the row (and below the divider).
  final String? helperText;

  /// Whether [label] is rendered in bold. Defaults to `false`.
  final bool boldLabel;

  /// Whether the item is interactive. Defaults to `true`.
  ///
  /// When `false`, all content is rendered in its disabled appearance and
  /// [onTap] is ignored.
  final bool enable;

  /// Callback invoked when the item is tapped.
  ///
  /// When non-null the item becomes a **navigation item**, shows its
  /// [indicator], and forwards taps to this callback.
  final VoidCallback? onTap;

  /// Navigation indicator shown when [onTap] is provided.
  ///
  /// - [CarbonListItemIndicatorPrevious] — chevron at the **start** of the row.
  /// - [CarbonListItemIndicatorNext] / [CarbonListItemIndicatorExternal] — icon at the **end**.
  ///
  /// Ignored when [onTap] is `null`. Defaults to [CarbonListItemDefaults.indicator].
  final CarbonListItemIndicator indicator;

  /// Whether the item should use the card decoration and rounded shape.
  final bool card;

  /// Controls the horizontal layout of the item.
  ///
  /// When `true` (default), the item spans the full width of the screen or container.
  /// When `false`, it is adapted for use within constrained layouts or containers
  /// with their own padding.
  final bool edgeToEdge;

  /// Whether to display the list item's skeleton
  final bool skeleton;

  /// Creates an Carbon list item with a plain text [label].
  const CarbonListItem({
    super.key,
    required String label,
    this.size = CarbonListItemSize.defaultSize,
    this.contentAlignment = CarbonListItemDefaults.contentAlignment,
    this.overline,
    this.extraLabel,
    this.description,
    this.belowTextContent,
    this.leading,
    this.trailing,
    this.bottomContent,
    this.divider = true,
    this.background = false,
    this.decoration,
    this.helperText,
    this.boldLabel = false,
    this.enable = true,
    this.onTap,
    this.indicator = CarbonListItemDefaults.indicator,
    this.card = false,
    this.edgeToEdge = true,
    this.skeleton = false,
    // Field is nullable for the .labelContent constructor; the parameter stays
    // non-nullable so that `label: null` is a compile-time error.
    // ignore: prefer_initializing_formals
  }) : label = label,
       labelContent = null;

  /// Creates an Carbon list item with fully custom [labelContent] instead of a
  /// plain text label.
  const CarbonListItem.labelContent({
    super.key,
    required Widget Function(
      BuildContext context,
      CarbonListItemControlState state,
    )
    labelContent,
    this.size = CarbonListItemSize.defaultSize,
    this.contentAlignment = CarbonListItemDefaults.contentAlignment,
    this.overline,
    this.extraLabel,
    this.description,
    this.belowTextContent,
    this.leading,
    this.trailing,
    this.bottomContent,
    this.divider = true,
    this.background = false,
    this.decoration,
    this.helperText,
    this.boldLabel = false,
    this.enable = true,
    this.onTap,
    this.indicator = CarbonListItemDefaults.indicator,
    this.card = false,
    this.edgeToEdge = true,
    this.skeleton = false,
  }) : label = null,
       // Field is nullable for the default constructor; the parameter stays
       // non-nullable so that `labelContent: null` is a compile-time error.
       // ignore: prefer_initializing_formals
       labelContent = labelContent;

  @override
  State<CarbonListItem> createState() => _CarbonListItemState();
}

class _CarbonListItemState extends State<CarbonListItem> {
  // Local interaction states — updated by MouseRegion, GestureDetector and
  // FocusNode so that hover/pressed/focused appearance is applied without
  // relying on a parent CarbonInheritedInteractionModel.
  bool _isHovered = false;
  bool _isPressed = false;
  bool _isFocused = false;

  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() => setState(() => _isFocused = _focusNode.hasFocus);

  /// Whether this item is interactive (has a tap callback and is enabled).
  bool get _isInteractive => widget.enable && widget.onTap != null;

  void _onEnter(_) => setState(() => _isHovered = true);
  void _onExit(_) => setState(() => _isHovered = false);

  void _onTapDown(_) {
    if (_isInteractive) {
      setState(() => _isPressed = true);
      HapticFeedback.lightImpact();
    }
  }

  void _onTapUp(_) => setState(() => _isPressed = false);
  void _onTapCancel() => setState(() => _isPressed = false);

  @override
  Widget build(BuildContext context) {
    final carbonTheme = CarbonTheme.of(context);
    final tokens = carbonTheme.componentsTokens(context).controlListItem;
    final typography = carbonTheme.typographyTokens;
    final colorScheme = carbonTheme.colorScheme(context);

    // Map background + onTap flags to the correct decoration type:
    // - background=true               → persistent background in all states
    // - background=false + onTap≠null → background visible only on interaction
    //                                   (hover / pressed / focused)
    // - background=false + onTap=null → no background ever (static/read-only item)
    final decoration =
        widget.decoration ??
        (widget.background
            ? CarbonListItemDecorationBackground(divider: widget.divider)
            : widget.onTap != null
            ? CarbonListItemDecorationBackgroundOnInteraction(
                divider: widget.divider,
              )
            : CarbonListItemDecorationNone(divider: widget.divider));

    // Resolve the interaction state from local hover/pressed/focused tracking.
    // Disabled takes priority over everything else.
    final state = CarbonListItemControlStateDeterminer(
      enabled: widget.enable,
      isPressed: _isPressed,
      isHovered: _isHovered,
      isFocused: _isFocused,
    ).determineControlState();

    // Resolve foreground colors once — reused in the content column and helper text.
    final foreground = CarbonListItemForegroundModifier(context);
    final contentColor = foreground.contentColor(widget.enable);
    final mutedColor = foreground.mutedColor(widget.enable);

    // Indicator placement: Previous → start, Next/External → end.
    final showPreviousIndicator =
        widget.onTap != null &&
        widget.indicator is CarbonListItemIndicatorPrevious;
    final showNextIndicator =
        widget.onTap != null &&
        widget.indicator is! CarbonListItemIndicatorPrevious;

    final verticalPadding = _verticalPadding(tokens);

    return CarbonSkeletonLayout(
      visible: widget.skeleton,
      hasSecurityMargin: true,
      shape: RoundedRectangleBorder(
        borderRadius:
            _resolveBorderRadius(tokens: tokens, decoration: decoration) ??
            BorderRadius.zero,
      ),
      content: (context) => ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: tokens.sizeMinWidth,
          maxWidth: tokens.sizeMaxWidth,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Group the full row and helper text into one accessibility node,
            // so screen readers announce the helper text when the item is focused.
            MergeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    // list item has a button role by default.
                    button:
                        widget.onTap != null &&
                        widget.indicator is! CarbonListItemIndicatorExternal,
                    // Link role only when external indicator is activated.
                    link:
                        widget.onTap != null &&
                        widget.indicator is CarbonListItemIndicatorExternal,
                    // TalkBack does not map the `link` flag to a spoken role
                    // for whole-node elements (unlike VoiceOver on iOS). The
                    // engine concatenates contentDescription as the announced
                    // text, so the link trait is conveyed through a localized
                    // hint instead.
                    hint:
                        widget.onTap != null &&
                            widget.indicator
                                is CarbonListItemIndicatorExternal &&
                            defaultTargetPlatform == TargetPlatform.android
                        ? CarbonLocalizations.of(context)?.core_link_trait_a11y
                        : null,
                    // Group all content (leading, labels, trailing) into single label
                    enabled: widget.enable,
                    child: Focus(
                      focusNode: _focusNode,
                      // Skip focus entirely for non-interactive items.
                      canRequestFocus: _isInteractive,
                      onKeyEvent: (_, event) {
                        if (!_isInteractive) return KeyEventResult.ignored;
                        if (event is KeyDownEvent &&
                            (event.logicalKey == LogicalKeyboardKey.enter ||
                                event.logicalKey == LogicalKeyboardKey.space)) {
                          widget.onTap?.call();
                          HapticFeedback.lightImpact();
                          return KeyEventResult.handled;
                        }
                        return KeyEventResult.ignored;
                      },
                      child: MouseRegion(
                        // Track hover only for interactive items — no cursor change on static items.
                        cursor: _isInteractive
                            ? SystemMouseCursors.click
                            : MouseCursor.defer,
                        onEnter: _isInteractive ? _onEnter : null,
                        onExit: _isInteractive ? _onExit : null,
                        child: GestureDetector(
                          onTap: widget.enable ? widget.onTap : null,
                          onTapDown: _isInteractive ? _onTapDown : null,
                          onTapUp: _isInteractive ? _onTapUp : null,
                          onTapCancel: _isInteractive ? _onTapCancel : null,
                          child: Container(
                            // Use BoxDecoration to support both the background color
                            // and the focus ring (border) simultaneously.
                            // The focus ring is drawn around the complete navigation
                            // target as required by the Carbon spec.
                            decoration: BoxDecoration(
                              color: CarbonListItemBackgroundModifier(context)
                                  .getBackgroundColor(state, decoration),
                              border: _resolveBorder(
                                colorScheme: colorScheme,
                                tokens: tokens,
                                decoration: decoration,
                                state: state,
                              ),
                              borderRadius: _resolveBorderRadius(
                                tokens: tokens,
                                decoration: decoration,
                              ),
                            ),
                            foregroundDecoration: decoration.divider
                                ? BoxDecoration(
                                    borderRadius: _resolveBorderRadius(
                                      tokens: tokens,
                                      decoration: decoration,
                                    ),
                                    border: Border(
                                      bottom: BorderSide(
                                        color: colorScheme.borderMuted,
                                        width: carbonTheme
                                            .componentsTokens(context)
                                            .divider
                                            .borderWidth,
                                      ),
                                    ),
                                  )
                                : null,
                            constraints: BoxConstraints(
                              minHeight: _minHeight(tokens),
                              minWidth: tokens.sizeMinWidth,
                            ),
                            // With bottomContent, the bottom padding moves below the
                            // bottom slot, so the row keeps its own
                            // bottom padding as the gap above the slot.
                            padding: EdgeInsets.only(
                              top: verticalPadding.top,
                              bottom: widget.bottomContent == null
                                  ? verticalPadding.bottom
                                  : 0,
                              left: _horizontalPadding(tokens),
                              right: _horizontalPadding(tokens),
                            ),
                            // Without bottomContent, the Align is a direct child of
                            // the padded container so it fills the minHeight constraint
                            // and can vertically center the row (contentAlignment.center).
                            // With bottomContent, a Column stacks the row and the
                            // full-width bottom content inside the background/border area.
                            child: widget.bottomContent == null
                                ? Align(
                                    alignment: _rowAlignment(),
                                    child: _buildRow(
                                      context,
                                      state,
                                      typography,
                                      contentColor,
                                      mutedColor,
                                      showPreviousIndicator,
                                      showNextIndicator,
                                    ),
                                  )
                                : Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Align(
                                        alignment: _rowAlignment(),
                                        child: _buildRow(
                                          context,
                                          state,
                                          typography,
                                          contentColor,
                                          mutedColor,
                                          showPreviousIndicator,
                                          showNextIndicator,
                                        ),
                                      ),
                                      // Bottom content — full-width, below the row, still
                                      // inside the background/border area. The
                                      // horizontal padding comes from the container
                                      // (same as the row); the gap above is the row's
                                      // bottom padding and the slot padding sits below.
                                      Padding(
                                        padding: EdgeInsets.only(
                                          top: verticalPadding.bottom,
                                          bottom: tokens
                                              .spacePaddingBlockBottomSlotListItemContainer,
                                        ),
                                        child: widget.bottomContent!(
                                          context,
                                          state,
                                        ),
                                      ),
                                    ],
                                  ), // Column
                          ), // Container
                        ), // GestureDetector
                      ), // MouseRegion
                    ), // Focus
                  ), // Semantics
                  // Helper text below the divider — included in MergeSemantics
                  // for screen reader accessibility.
                  if (widget.helperText != null &&
                      widget.helperText!.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(
                        top: tokens.spacePaddingBlockTopHelperText,
                        left: _horizontalPadding(tokens),
                        right: _horizontalPadding(tokens),
                      ),
                      child: Text(
                        widget.helperText!,
                        style: typography
                            .typeLabelDefaultMedium(context)
                            .copyWith(color: mutedColor),
                      ),
                    ),
                ],
              ),
            ), // MergeSemantics
          ],
        ),
      ),
    );
  }

  // Helper methods for layout (used by build)

  double _minHeight(CarbonListItemTokens tokens) => switch (widget.size) {
    CarbonListItemSize.defaultSize => tokens.sizeMinHeightDefault,
    CarbonListItemSize.smallSize => tokens.sizeMinHeightSmall,
  };

  CrossAxisAlignment _rowCrossAxisAlignment() =>
      switch (widget.contentAlignment) {
        CarbonListItemContentAlignment.center => CrossAxisAlignment.center,
        CarbonListItemContentAlignment.top => CrossAxisAlignment.start,
      };

  /// Main horizontal row: indicator, leading slot, content column,
  /// trailing slot and next indicator.
  Widget _buildRow(
    BuildContext context,
    CarbonListItemControlState state,
    CarbonTypography typography,
    Color contentColor,
    Color mutedColor,
    bool showPreviousIndicator,
    bool showNextIndicator,
  ) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .controlListItem;
    return Row(
      crossAxisAlignment: _rowCrossAxisAlignment(),
      children: [
        // Previous indicator — chevron at the start of the row.
        if (showPreviousIndicator) ...[
          _buildIndicator(
            context,
            state,
            CarbonTheme.of(context).packageName,
            contentAlignment: widget.contentAlignment,
            size: widget.size,
          ),
          SizedBox(width: tokens.spaceColumnGap),
        ],

        // Leading slot — only the Content variant is capped by
        // sizeMaxSizeLeadingTrailingSlot (see _buildContentSlot); typed slots
        // stay unconstrained so widescreen extra-large images fit
        // (e.g., 56px height × 16/9 ratio = 100px width, which exceeds
        // the 96px sizeMaxSizeLeadingTrailingSlot token).
        if (widget.leading != null && !showPreviousIndicator) ...[
          _buildLeading(
            context,
            widget.leading!,
            enable: widget.enable,
            state: state,
            contentAlignment: widget.contentAlignment,
            size: widget.size,
          ),
          SizedBox(width: tokens.spaceColumnGap),
        ],

        // Content column — expands to fill remaining space.
        Expanded(
          child: _buildContent(
            context,
            typography,
            contentColor,
            mutedColor,
            state,
          ),
        ),

        // Trailing slot — only the Content variant is capped by
        // sizeMaxSizeLeadingTrailingSlot (see _buildContentSlot); typed slots
        // stay unconstrained so widescreen extra-large images fit
        // (e.g., 56px height × 16/9 ratio = 100px width, which exceeds
        // the 96px sizeMaxSizeLeadingTrailingSlot token).
        if (widget.trailing != null) ...[
          SizedBox(width: tokens.spaceColumnGap),
          _buildTrailing(
            context,
            widget.trailing!,
            enable: widget.enable,
            state: state,
            contentAlignment: widget.contentAlignment,
            size: widget.size,
          ),
        ],

        // Next / External indicator — icon at the end of the row.
        if (showNextIndicator) ...[
          SizedBox(width: tokens.spaceColumnGap),
          _buildIndicator(
            context,
            state,
            CarbonTheme.of(context).packageName,
            contentAlignment: widget.contentAlignment,
            size: widget.size,
          ),
        ],
      ],
    );
  }

  Alignment _rowAlignment() => switch (widget.contentAlignment) {
    CarbonListItemContentAlignment.center => Alignment.centerLeft,
    CarbonListItemContentAlignment.top => Alignment.topLeft,
  };

  MainAxisAlignment _contentMainAxisAlignment() =>
      switch (widget.contentAlignment) {
        CarbonListItemContentAlignment.center => MainAxisAlignment.center,
        CarbonListItemContentAlignment.top => MainAxisAlignment.start,
      };

  /// Computes vertical padding for the row.
  ///
  /// When [contentAlignment] is [top], a counterweight token is used so the
  /// leading/trailing assets align visually with the first line of text.
  ({double top, double bottom}) _verticalPadding(CarbonListItemTokens tokens) {
    return switch (widget.size) {
      CarbonListItemSize.defaultSize => switch (widget.contentAlignment) {
        CarbonListItemContentAlignment.center => (
          top: tokens.spacePaddingBlockDefault,
          bottom: tokens.spacePaddingBlockDefault,
        ),
        CarbonListItemContentAlignment.top => (
          top: tokens.spacePaddingBlockTopAlignmentTopCounterweightDefault,
          bottom: tokens.spacePaddingBlockDefault,
        ),
      },
      CarbonListItemSize.smallSize => switch (widget.contentAlignment) {
        CarbonListItemContentAlignment.center => (
          top: tokens.spacePaddingBlockSmall,
          bottom: tokens.spacePaddingBlockSmall,
        ),
        CarbonListItemContentAlignment.top => (
          top: tokens.spacePaddingBlockTopAlignmentTopCounterweightSmall,
          bottom: tokens.spacePaddingBlockSmall,
        ),
      },
    };
  }

  /// Returns the horizontal padding based on edgeToEdge setting.
  /// When [edgeToEdge] is true, uses grid margin (full width).
  /// When false, uses the component's spacePaddingInline token.
  double _horizontalPadding(CarbonListItemTokens tokens) {
    return widget.edgeToEdge
        ? CarbonTheme.of(context).gridScheme(context).margin
        : tokens.spacePaddingInline;
  }

  Border? _resolveBorder({
    required CarbonColorScheme colorScheme,
    required CarbonListItemTokens tokens,
    required CarbonListItemDecoration decoration,
    required CarbonListItemControlState state,
  }) {
    if (_isFocused && _isInteractive) {
      return Border.all(
        color: colorScheme.actionFocus,
        width: tokens.borderWidthDefault,
      );
    }

    return switch (decoration) {
      CarbonListItemDecorationOutlined() => Border.all(
        color: widget.enable
            ? colorScheme.borderDefault
            : colorScheme.actionDisabled,
        width: tokens.borderWidthDefault,
      ),
      CarbonListItemDecorationOutlinedOnInteraction() => switch (state) {
        CarbonListItemControlState.hovered ||
        CarbonListItemControlState.pressed => Border.all(
          color: colorScheme.borderDefault,
          width: tokens.borderWidthDefault,
        ),
        CarbonListItemControlState.enabled ||
        CarbonListItemControlState.disabled ||
        CarbonListItemControlState.focused => null,
      },
      CarbonListItemDecorationNone() ||
      CarbonListItemDecorationBackground() ||
      CarbonListItemDecorationBackgroundOnInteraction() => null,
    };
  }

  BorderRadius? _resolveBorderRadius({
    required CarbonListItemTokens tokens,
    required CarbonListItemDecoration decoration,
  }) {
    final hasContainedDecoration = switch (decoration) {
      CarbonListItemDecorationBackground() ||
      CarbonListItemDecorationBackgroundOnInteraction() ||
      CarbonListItemDecorationOutlined() ||
      CarbonListItemDecorationOutlinedOnInteraction() => true,
      CarbonListItemDecorationNone() => false,
    };

    if (!widget.card && !_isFocused && !hasContainedDecoration) {
      return null;
    }

    final radius = widget.card
        ? switch (CarbonThemeConfigModel.of(context)?.cardItem?.rounded ??
              true) {
            true => tokens.borderRadiusRounded,
            false => tokens.borderRadiusDefault,
          }
        : tokens.borderRadiusDefault;

    return BorderRadius.circular(radius);
  }

  /// Caps a custom Content slot to [CarbonListItemTokens.sizeMaxSizeLeadingTrailingSlot]
  /// on both dimensions.
  ///
  /// Shared by the leading and trailing Content variants; typed slots
  /// (icon, image, flag, avatar…) keep their own token-based sizing.
  static Widget _buildContentSlot(BuildContext context, Widget content) {
    final maxSize = CarbonTheme.of(context)
        .componentsTokens(context)
        .controlListItem
        .sizeMaxSizeLeadingTrailingSlot;
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxSize, maxHeight: maxSize),
      child: content,
    );
  }

  // -------------------------------------------------------------------------
  // Leading builder
  // -------------------------------------------------------------------------

  /// Converts an [CarbonListItemLeading] data object into its rendered widget.
  ///
  /// Handles icons (with dynamic size), images (with format support), flags,
  /// avatars and custom builders.
  /// Respects the [enable] state for color opacity adjustments.
  static Widget _buildLeading(
    BuildContext context,
    CarbonListItemLeading leading, {
    required bool enable,
    required CarbonListItemControlState state,
    required CarbonListItemContentAlignment contentAlignment,
    required CarbonListItemSize size,
  }) {
    return switch (leading) {
      CarbonListItemLeadingContent(:final builder) => _buildContentSlot(
        context,
        builder(context, state),
      ),
      CarbonListItemLeadingIcon(:final iconStatus, :final size) =>
        // Icon container: dynamic size based on icon size.
        // Wrap in Semantics to vocalize functional status (Warning, Negative, Info).
        _buildIconContainer(
          context,
          _wrapWithStatusSemantics(
            context,
            CarbonListItemAssetBuilder.buildIcon(
              context,
              iconStatus,
              enable: enable,
              size: size.assetSize,
            ),
            iconStatus,
          ),
          size.assetSize,
        ),
      CarbonListItemLeadingImage(
        :final asset,
        :final provider,
        :final placeholder,
        :final semanticsLabel,
        :final size,
        :final format,
        :final rounded,
      ) =>
        // Image container: dynamic dimensions based on size and format
        _buildImageContainer(
          context,
          CarbonListItemAssetBuilder.buildImageSlot(
            context,
            asset: asset,
            provider: provider,
            placeholder: placeholder,
            semanticsLabel: semanticsLabel,
            size: size.assetSize,
            format: format,
            rounded: rounded,
          ),
          size,
          format,
        ),
      // TODO[v1.0]: Uncomment when flag support is implemented.
      // Flag container: width is hardcoded (no sizeFlagWidth token available),
      // CarbonListItemLeadingFlag(:final flag) => _buildFlagContainer(
      //   context,
      //   flag,
      // ),
      // TODO[v1.0]: Uncomment when avatar support is implemented.
      // CarbonListItemLeadingAvatar(:final avatar) => avatar,
      // Custom: flexible container
      CarbonListItemLeadingCustom(:final builder) => builder(
        context,
        enable: enable,
      ),
    };
  }

  /// Builds an image container sized to [size] and [format].
  ///
  /// The height always comes from the [size] token
  /// ([CarbonListItemAssetSize.medium] / `.large` / `.extraLarge`); the width is
  /// derived from that height using [format]'s ratio (1:1 for square, 16:9 for widescreen).
  static Widget _buildImageContainer(
    BuildContext context,
    Widget image,
    CarbonListItemImageSize size,
    CarbonListItemImageFormat format,
  ) {
    final height = size.assetSize.value(context);
    // For widescreen format, use ceilToDouble to get an exact float width
    // (e.g., 56 × 16/9 = 99.55px → 100px instead of 99.55px).
    final width = (format == CarbonListItemImageFormat.square)
        ? height * format.ratio
        : (height * format.ratio).ceilToDouble();

    return SizedBox(width: width, height: height, child: image);
  }

  /// Builds an icon container with dimensions based on icon size.
  static Widget _buildIconContainer(
    BuildContext context,
    Widget icon,
    CarbonListItemAssetSize size,
  ) {
    // Icon container uses token-defined dimensions
    final dimension = size.value(context);
    return SizedBox(width: dimension, height: dimension, child: icon);
  }

  // TODO[v1.0]: Uncomment when flag support is implemented.
  // /// Builds a flag container.
  // ///
  // /// Width is hardcoded ([_kFlagWidth], no dedicated size token available),
  // /// height comes from the [CarbonListItemTokens.sizeFlagHeight] token.
  // /// Shared by both leading and trailing flag slots.
  // static Widget _buildFlagContainer(BuildContext context, Widget flag) {
  //   return SizedBox(
  //     width: _kFlagWidth,
  //     height: CarbonTheme.of(
  //       context,
  //     ).componentsTokens(context).controlListItem.sizeFlagHeight,
  //     child: flag,
  //   );
  // }

  // -------------------------------------------------------------------------
  // Trailing builder
  // -------------------------------------------------------------------------

  /// Converts an [CarbonListItemTrailing] data object into its rendered widget.
  ///
  /// Handles text variants (label, muted, strong), badges, tags, icons,
  /// images, flags, avatars and custom builders.
  /// Respects the [enable] state for color opacity adjustments.
  static Widget _buildTrailing(
    BuildContext context,
    CarbonListItemTrailing trailing, {
    required bool enable,
    required CarbonListItemControlState state,
    required CarbonListItemContentAlignment contentAlignment,
    required CarbonListItemSize size,
  }) {
    return switch (trailing) {
      CarbonListItemTrailingContent(:final builder) => _buildContentSlot(
        context,
        builder(context, state),
      ),
      CarbonListItemTrailingText(:final textType) => _buildTrailingText(
        context,
        textType,
        enable,
        contentAlignment: contentAlignment,
        size: size,
      ),
      CarbonListItemTrailingBadge(:final badge) => badge(enable),
      CarbonListItemTrailingTag(:final tag) => tag(enable),
      CarbonListItemTrailingIcon(:final iconStatus, :final size) =>
        // Icon container: dynamic size based on icon size.
        // Wrap in Semantics to vocalize functional status (Warning, Negative, Info).
        _buildIconContainer(
          context,
          _wrapWithStatusSemantics(
            context,
            CarbonListItemAssetBuilder.buildIcon(
              context,
              iconStatus,
              enable: enable,
              size: size.assetSize,
            ),
            iconStatus,
          ),
          size.assetSize,
        ),
      CarbonListItemTrailingImage(
        :final asset,
        :final provider,
        :final placeholder,
        :final semanticsLabel,
        :final size,
        :final format,
        :final rounded,
      ) =>
        // Image container: dynamic dimensions based on size and format
        _buildImageContainer(
          context,
          CarbonListItemAssetBuilder.buildImageSlot(
            context,
            asset: asset,
            provider: provider,
            placeholder: placeholder,
            semanticsLabel: semanticsLabel,
            size: size.assetSize,
            format: format,
            rounded: rounded,
          ),
          size,
          format,
        ),
      // TODO[v1.0]: Uncomment when flag support is implemented.
      // CarbonListItemTrailingFlag(:final flag) => _buildFlagContainer(
      //   context,
      //   flag,
      // ),
      // TODO[v1.0]: Uncomment when avatar support is implemented.
      // CarbonListItemTrailingAvatar(:final avatar) => avatar,
      CarbonListItemTrailingCustom(:final builder) => builder(
        context,
        enable: enable,
      ),
    };
  }

  /// Renders the text-trailing variant — handles all [CarbonListItemTrailingTextType] combinations.
  ///
  /// Maps text style (label, muted, strong) to appropriate colors and typography.
  /// Handles single and double-line text layouts (label + extraLabel).
  ///
  /// When [contentAlignment] is [CarbonListItemContentAlignment.top], applies the
  /// same top-alignment counterweight token as the leading/content text slots,
  /// selected from the item's own [size].
  static Widget _buildTrailingText(
    BuildContext context,
    CarbonListItemTrailingTextType textType,
    bool enable, {
    required CarbonListItemContentAlignment contentAlignment,
    required CarbonListItemSize size,
  }) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .controlListItem;
    final typography = CarbonTheme.of(context).typographyTokens;
    final foreground = CarbonListItemForegroundModifier(context);
    final contentColor = foreground.contentColor(enable);
    final mutedColor = foreground.mutedColor(enable);

    final topPadding = contentAlignment == CarbonListItemContentAlignment.top
        ? switch (size) {
            CarbonListItemSize.defaultSize =>
              tokens.spacePaddingBlockTopAlignmentTopTextContainerDefault,
            CarbonListItemSize.smallSize =>
              tokens.spacePaddingBlockTopAlignmentTopTextContainerSmall,
          }
        : 0.0;

    final content = switch (textType) {
      CarbonListItemTrailingLabel(:final text) => Text(
        text,
        style: typography
            .typeLabelDefaultLarge(context)
            .copyWith(color: contentColor),
      ),
      CarbonListItemTrailingLabelMuted(:final text) => Text(
        text,
        style: typography
            .typeLabelDefaultLarge(context)
            .copyWith(color: mutedColor),
      ),
      CarbonListItemTrailingLabelStrong(:final text) => Text(
        text,
        style: typography
            .typeLabelStrongLarge(context)
            .copyWith(color: contentColor),
      ),
      CarbonListItemTrailingLabelAndExtraLabel(
        :final text,
        :final extraLabel,
      ) =>
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              text,
              style: typography
                  .typeLabelDefaultLarge(context)
                  .copyWith(color: contentColor),
            ),
            Text(
              extraLabel,
              style: typography
                  .typeLabelStrongMedium(context)
                  .copyWith(color: contentColor),
            ),
          ],
        ),
    };

    return Padding(
      padding: EdgeInsets.only(top: topPadding),
      child: content,
    );
  }

  // -------------------------------------------------------------------------
  // Navigation indicator
  // -------------------------------------------------------------------------

  /// Builds the navigation indicator (chevron or external-link icon).
  ///
  /// When [enable] is `false`, the indicator uses [contentDisabled] so it
  /// remains visible (just dimmed) — instead of the potentially transparent
  /// [actionDisabled] color. Resolves the correct asset based on the indicator type.
  ///
  /// When [contentAlignment] is [CarbonListItemContentAlignment.top], applies
  /// the same top padding as the content column to align the indicator with
  /// the first line of text.
  Widget _buildIndicator(
    BuildContext context,
    CarbonListItemControlState state,
    String packageName, {
    required CarbonListItemContentAlignment contentAlignment,
    required CarbonListItemSize size,
  }) {
    const indicatorSize = CarbonListItemAssetSize.small;

    // Apply the same top padding as the content column when alignment is top.
    // This aligns the indicator (12px) with the first line of text.
    final topPadding = contentAlignment == CarbonListItemContentAlignment.top
        ? (size == CarbonListItemSize.defaultSize
              ? CarbonTheme.of(context)
                    .componentsTokens(context)
                    .controlListItem
                    .spacePaddingBlockTopAlignmentTopTextContainerDefault
              : CarbonTheme.of(context)
                    .componentsTokens(context)
                    .controlListItem
                    .spacePaddingBlockTopAlignmentTopTextContainerSmall)
        : 0.0;

    return Padding(
      padding: EdgeInsets.only(top: topPadding),
      child: switch (widget.indicator) {
        CarbonListItemIndicatorNext() =>
          CarbonListItemAssetBuilder.buildIndicatorIcon(
            context,
            AppAssets.icons.componentListItemNext,
            indicatorSize,
            state,
            packageName,
            enable: widget.enable,
          ),
        CarbonListItemIndicatorPrevious() =>
          CarbonListItemAssetBuilder.buildIndicatorIcon(
            context,
            AppAssets.icons.componentListItemPrevious,
            indicatorSize,
            state,
            packageName,
            enable: widget.enable,
          ),
        CarbonListItemIndicatorExternal() =>
          CarbonListItemAssetBuilder.buildIndicatorIcon(
            context,
            AppAssets.icons.componentListItemExternalLink,
            indicatorSize,
            state,
            packageName,
            enable: widget.enable,
          ),
      },
    );
  }

  /// Wraps [child] in a [Semantics] widget when [iconStatus] carries an
  /// accessibility label.
  ///
  /// When the icon status is Warning, Negative, or Info, adds a semantic label
  /// so screen readers announce the status.
  static Widget _wrapWithStatusSemantics(
    BuildContext context,
    Widget child,
    CarbonIconStatus iconStatus,
  ) {
    final l10n = CarbonLocalizations.of(context);
    final String? label = switch (iconStatus) {
      Neutral() => iconStatus.semanticsLabel,
      Accent() => iconStatus.semanticsLabel,
      Warning() => l10n?.core_common_warning_a11y,
      Negative() => l10n?.core_common_error_a11y,
      Info() => l10n?.core_common_info_a11y,
      _ => null,
    };

    if (label == null) return child;

    return Semantics(label: label, child: child);
  }

  // -------------------------------------------------------------------------
  // Content column
  // -------------------------------------------------------------------------

  /// Renders the center content column with overline, label, extra-label and description.
  ///
  /// Applies typography and colors from tokens. Respects [boldLabel] to use
  /// strong typography. Uses [contentColor] for labels and [mutedColor] for
  /// overline and description.
  ///
  /// When [contentAlignment] is [CarbonListItemContentAlignment.top], an extra
  /// top padding ([CarbonListItemTokens.spacePaddingBlockTopAlignmentTopTextContainerDefault]
  /// / `...Small`) is applied on top of the row-level counterweight padding,
  /// so the first line of text aligns visually with the leading/trailing assets.
  Widget _buildContent(
    BuildContext context,
    CarbonTypography typography,
    Color contentColor,
    Color mutedColor,
    CarbonListItemControlState state,
  ) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .controlListItem;
    final topPadding =
        widget.contentAlignment == CarbonListItemContentAlignment.top
        ? switch (widget.size) {
            CarbonListItemSize.defaultSize =>
              tokens.spacePaddingBlockTopAlignmentTopTextContainerDefault,
            CarbonListItemSize.smallSize =>
              tokens.spacePaddingBlockTopAlignmentTopTextContainerSmall,
          }
        : 0.0;

    return Padding(
      padding: EdgeInsets.only(top: topPadding),
      child: Column(
        mainAxisAlignment: _contentMainAxisAlignment(),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.overline != null)
            Text(
              widget.overline!,
              style: typography
                  .typeLabelModerateSmall(context)
                  .copyWith(color: mutedColor),
            ),
          if (widget.labelContent != null)
            widget.labelContent!(context, state)
          else
            Text(
              widget.label!,
              style:
                  (widget.boldLabel
                          ? typography.typeLabelStrongLarge(context)
                          : typography.typeLabelDefaultLarge(context))
                      .copyWith(color: contentColor),
            ),
          if (widget.extraLabel != null && widget.extraLabel!.isNotEmpty)
            Text(
              widget.extraLabel!,
              style: typography
                  .typeLabelStrongMedium(context)
                  .copyWith(color: contentColor),
            ),
          if (widget.description != null && widget.description!.isNotEmpty)
            Text(
              widget.description!,
              style: typography
                  .typeLabelDefaultMedium(context)
                  .copyWith(color: mutedColor),
            ),
          if (widget.belowTextContent != null)
            widget.belowTextContent!(context, state),
        ],
      ),
    );
  }
}
