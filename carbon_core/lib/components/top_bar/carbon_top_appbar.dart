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
/// TopBar (Material implementation).
///
/// {@category TopBar}
library;

import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/button/internal/carbon_button_control_state.dart';
import 'package:carbon_core/components/button/carbon_button.dart';
import 'package:carbon_core/components/common/carbon_icon.dart';
import 'package:carbon_core/components/top_bar/internal/carbon_top_bar_style_modifier.dart';
import 'package:carbon_core/components/top_bar/internal/carbon_topappbar_actions_modifier.dart';
import 'package:carbon_core/components/top_bar/carbon_top_bar.dart';
import 'package:carbon_core/components/top_bar/carbon_top_bar_action_config.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Defines the avatar type for an avatar action.
enum CarbonTopAppBarActionAvatar { image, monogram }

/// The [SliverAppBar.toolbarHeight] value defined in [SliverAppBar.medium] for medium app bar
const double _mediumHeight = 112;

/// The [SliverAppBar.toolbarHeight] value defined in [SliverAppBar.large] for medium app bar
const double _largeHeight = 152;

/// [Carbon Android Top app bar design guidelines](https://r.orange.fr/r/S-carbon-doc-android-app-bar)
///
/// **Reference design version : 1.0.0**
///
/// Top app bars display information and actions at the top of the screen.
///
/// The [CarbonTopAppBar] is a flexible app bar that can be customized with different sizes, icons, titles, and actions.
/// It supports leading icons, avatars, and custom action widgets to fit your app's requirements.
///
/// Typically, [CarbonTopAppBar] is used in the [Scaffold.appBar] property.
///
/// CarbonTopAppBar default appearance is opaque but, if you need a translucent blurred top app bar as specified on Carbon design side.
/// To do this, use CarbonTopAppBar with translucent parameter set to true and :
/// * Avoid wrapping the body in a [SafeArea] as the content must scroll behind the app bar to be visible through the blur.
/// * Set the [Scaffold.extendBodyBehindAppBar] property to `true`.
///
/// ### Example of code:
///
/// ```dart
/// Scaffold(
///   extendBodyBehindAppBar: true,
///   appBar: CarbonTopAppBar(...),
///   body: MyScrollableContent(),
/// );
/// ```
///
///
/// For the [CarbonTopBarSize.small] size, the app bar has a fixed height.
/// If you need a variable height, you can use [CarbonTopBarSize.medium] or [CarbonTopBarSize.large],
/// allowing you to adjust the top app bar's height as needed.
///
/// ### Parameters:
/// - [title]: The title to be displayed in the top app bar.
/// - [size]: The different size for top app bar [CarbonTopBarSize] it can be smal, medium or large.
/// - [trailingActions]: The actions displayed at the end of the top app bar. These can be
///     type of [CarbonTopBarActionConfig] or [CarbonTopAppBarAvatarConfig].
///     The default layout here is a [Row], so actions will be placed horizontally.
///     The maximum recommended number of actions is three, it list of [CarbonTopBarActionConfig],
///     Please use a dropdown menu if you need more than three actions.
/// - [centerTitle]: Whether to center the title. Defaults to false.
/// - [translucent]: Whether the top app bar should be translucent.
/// - [expandedHeight]: This top app bar's height. Should be applied only for
///     [CarbonTopBarSize.medium] and [CarbonTopBarSize.large] for [CarbonTopBarSize.small] wll be ignored,
///     this value will represent the maximum height that the bar will be allowed to expand.
/// - [titleMaxLines]: Specifies the number of lines the title can span for medium and large top app bars.
/// - [showAvatar]: Whether to show an avatar as action at the left side of the top app bar. Defaults to false.
///
/// ```dart
/// CarbonTopAppBar(
///   size: CarbonTopBarSize.small,
///   title: 'Profile',
///   translucent: true,
///   centerTitle: true,
///   showAvatar: true,
///   leadingActions: [
///       CarbonTopBarActionConfig.back(
///         onActionPressed: () => Navigator.of(context).pop(),
///       ),
///     ],
///   trailingActions: [
///       CarbonTopBarActionConfig.icon(
///         customIcon: "assets/icons/search.svg",
///         contentDescription: "Search",
///         onActionPressed: () {
///           // Handle search action
///         },
///       ),
///     CarbonTopBarActionConfig.avatar(
///       avatarConfig: CarbonTopAppBarAvatarConfig(
///         monogram: 'A',
///       ),
///     ),
///    ],
/// )
/// ```

class CarbonTopAppBar extends StatefulWidget implements PreferredSizeWidget {
  final CarbonTopBarSize size;
  final String? title;
  final List<CarbonTopBarActionConfig>? leadingActions;
  final List<CarbonTopBarActionConfig>? trailingActions;
  final bool? centerTitle;
  final bool translucent;
  final double? expandedHeight;
  final int titleMaxLines;
  final bool showAvatar;
  final String? icon;

  const CarbonTopAppBar({
    super.key,
    this.size = CarbonTopBarSize.small,
    this.leadingActions,
    this.title,
    this.trailingActions,
    this.centerTitle = false,
    this.translucent = false,
    this.expandedHeight,
    this.titleMaxLines = 1,
    this.showAvatar = false,
    this.icon,
  });

  @override
  State<CarbonTopAppBar> createState() => _CarbonTopAppBarState();

  // Helper method to calculate the preferred height based on the AppBar size
  static double getHeight(CarbonTopBarSize size, double? expandedHeight) {
    if (size == CarbonTopBarSize.medium) {
      // Use expandedHeight if provided and greater than or equal to _mediumHeight;
      // otherwise, default to _mediumHeight
      return (expandedHeight == null || expandedHeight < _mediumHeight)
          ? _mediumHeight
          : expandedHeight;
    }
    if (size == CarbonTopBarSize.large) {
      // Use expandedHeight if provided and greater than or equal to _largeHeight;
      // otherwise, default to _largeHeight
      return (expandedHeight == null || expandedHeight < _largeHeight)
          ? _largeHeight
          : expandedHeight;
    }
    return kToolbarHeight;
  }

  @override
  Size get preferredSize => Size.fromHeight(getHeight(size, expandedHeight));
  static Size getPreferredSize({
    CarbonTopBarSize size = CarbonTopBarSize.small,
    double? expandedHeight,
  }) {
    return Size.fromHeight(getHeight(size, expandedHeight));
  }
}

class _CarbonTopAppBarState extends State<CarbonTopAppBar> {
  @override
  PreferredSizeWidget build(BuildContext context) {
    final topAppBarActionsModifier = CarbonTopAppBarActionsModifier();
    final topAppBarBackgroundColorModifier = CarbonTopBarStyleModifier(context);

    final trailingActions = widget.trailingActions != null
        ? List.generate(
            widget.trailingActions!.length,
            (index) => widget.trailingActions![index]
                .buildTopAppbarTrailingAction(context, widget.showAvatar),
          )
        : null;

    switch (widget.size) {
      case CarbonTopBarSize.small:
        return _buildSmallTopAppBar(
          topAppBarActionsModifier,
          topAppBarBackgroundColorModifier,
          trailingActions,
        );
      case CarbonTopBarSize.medium:
        return _buildMediumTopAppBar(
          topAppBarActionsModifier,
          topAppBarBackgroundColorModifier,
          trailingActions,
        );
      case CarbonTopBarSize.large:
        return _buildLargeTopAppBar(
          topAppBarActionsModifier,
          topAppBarBackgroundColorModifier,
          trailingActions,
        );
    }
  }

  /// Builds a small top app bar with custom styling and modifiers.
  ///
  /// This method creates a [PreferredSize] widget that contains a styled [AppBar]
  /// with optional leading and action widgets, background blur effect, and border decoration.
  PreferredSize _buildSmallTopAppBar(
    CarbonTopAppBarActionsModifier actionsModifier,
    CarbonTopBarStyleModifier styleModifier,
    List<Widget>? trailingActions,
  ) {
    final backgroundColor = styleModifier.getBackgroundColor(
      widget.translucent,
    );
    return PreferredSize(
      preferredSize: Size.fromHeight(widget.preferredSize.height),
      child: ClipRect(
        child: BackdropFilter(
          filter: styleModifier.getBlurEffect(),
          child: Container(
            decoration: BoxDecoration(border: styleModifier.getBorder()),
            child: AppBar(
              centerTitle: widget.centerTitle,
              title: Text(
                widget.title ?? "",
                maxLines: 1,
                style: TextStyle(
                  color: CarbonTheme.of(context)
                      .colorScheme(context)
                      .contentDefault,
                  overflow: TextOverflow.ellipsis,
                  fontFamily: CarbonTheme.of(context).fontFamily,
                ),
              ),
              automaticallyImplyLeading: false,
              leading: actionsModifier.getLeadingIconButton(
                context,
                widget.leadingActions?.first,
              ),
              actions: trailingActions,
              backgroundColor: backgroundColor,
            ),
          ),
        ),
      ),
    );
  }

  /// Builds a medium-sized top app bar with custom styling and modifiers.
  ///
  /// This method creates a [PreferredSize] widget containing a [CustomScrollView]
  /// with a [SliverAppBar] that supports expanded height, custom title, leading widget,
  /// actions, and styling options such as background blur and border decoration.
  PreferredSize _buildMediumTopAppBar(
    CarbonTopAppBarActionsModifier actionsModifier,
    CarbonTopBarStyleModifier styleModifier,
    List<Widget>? trailingActions,
  ) {
    final backgroundColor = styleModifier.getBackgroundColor(
      widget.translucent,
    );
    // Determine the height: if expandedHeight is null or less than _mediumHeight,
    // use _mediumHeight; otherwise, use expandedHeight entered by user
    final height =
        (widget.expandedHeight == null ||
            widget.expandedHeight! < _mediumHeight)
        ? _mediumHeight
        : widget.expandedHeight!;
    return PreferredSize(
      preferredSize: Size.fromHeight(height),
      child: ClipRect(
        child: BackdropFilter(
          filter: styleModifier.getBlurEffect(),
          child: Container(
            decoration: BoxDecoration(border: styleModifier.getBorder()),
            child: CustomScrollView(
              slivers: [
                SliverAppBar.medium(
                  expandedHeight: height,
                  title: Text(
                    widget.title ?? "",
                    style: TextStyle(
                      color: CarbonTheme.of(context)
                          .colorScheme(context)
                          .contentDefault,
                      fontFamily: Theme.of(context)
                          .appBarTheme
                          .titleTextStyle
                          ?.fontFamily,
                    ),
                    maxLines: widget.titleMaxLines,
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                  ),
                  automaticallyImplyLeading: false,
                  leading: widget.leadingActions?.isNotEmpty == true
                      ? actionsModifier.getLeadingIconButton(
                          context,
                          widget.leadingActions!.first,
                        )
                      : null,
                  actions: trailingActions != null
                      ? actionsModifier
                            .getTrailingActionList(
                              context,
                              widget.trailingActions,
                              trailingActions,
                            )
                            ?.map((action) => Center(child: action))
                            .toList()
                      : null,
                  backgroundColor: backgroundColor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Builds a large-sized top app bar with custom styling and modifiers.
  ///
  /// This method creates a [PreferredSize] widget containing a [CustomScrollView]
  /// with a [SliverAppBar] configured for large display, supporting expanded height,
  /// custom title, leading widget, actions, and styling options such as background blur and border decoration.
  PreferredSize _buildLargeTopAppBar(
    CarbonTopAppBarActionsModifier actionsModifier,
    CarbonTopBarStyleModifier styleModifier,
    List<Widget>? trailingActions,
  ) {
    final backgroundColor = styleModifier.getBackgroundColor(
      widget.translucent,
    );
    // Determine the height: if expandedHeight is null or less than _largeHeight,
    // use _largeHeight; otherwise, use expandedHeight entered by user
    final height =
        (widget.expandedHeight == null || widget.expandedHeight! < _largeHeight)
        ? _largeHeight
        : widget.expandedHeight!;
    return PreferredSize(
      preferredSize: Size.fromHeight(height),
      child: ClipRect(
        child: BackdropFilter(
          filter: styleModifier.getBlurEffect(),
          child: Container(
            decoration: BoxDecoration(border: styleModifier.getBorder()),
            child: CustomScrollView(
              slivers: [
                SliverAppBar.large(
                  expandedHeight: height,
                  title: Text(
                    widget.title ?? "",
                    style: TextStyle(
                      color: CarbonTheme.of(context)
                          .colorScheme(context)
                          .contentDefault,
                      fontFamily: Theme.of(context)
                          .appBarTheme
                          .titleTextStyle
                          ?.fontFamily,
                    ),
                    maxLines: widget.titleMaxLines,
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                  ),
                  automaticallyImplyLeading: false,
                  leading: actionsModifier.getLeadingIconButton(
                    context,
                    widget.leadingActions!.first,
                  ),
                  actions: trailingActions != null
                      ? actionsModifier
                            .getTrailingActionList(
                              context,
                              widget.trailingActions,
                              trailingActions,
                            )
                            ?.map((action) => Center(child: action))
                            .toList()
                      : null,
                  backgroundColor: backgroundColor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Configuration class for the Avatar component within the [CarbonTopAppBar].
///
/// This class defines the visual and accessibility properties of an avatar,
/// supporting two main modes:
/// 1. **Icon/Image Mode**: Using [image] to display as an image.
/// 2. **Monogram Mode**: Using [monogram] to display initials (e.g., "A").
///
/// ### Parameters:
/// - [image]: Provides the graphical asset.
/// - [monogram]: The single letter monogram for this avatar.
/// - [contentDescription]: Ensures accessibility compliance.
/// - [monogramBackgroundColor]: The background color of the monogram.
/// - [monogramColor]: The color of the monogram.
///
class CarbonTopAppBarAvatarConfig {
  final String? image;
  final String? monogram;
  final String? contentDescription;
  final Color? monogramBackgroundColor;
  final Color? monogramColor;

  CarbonTopAppBarAvatarConfig({
    this.image,
    this.monogram,
    this.contentDescription,
    this.monogramBackgroundColor,
    this.monogramColor,
  });
}

///@nodoc
/// This class is a custom widget designed to incorporate a badge into an icon button.
///
/// It was created because the `CarbonButton` does not yet support badges directly.
///
/// The widget manages its own pressed state internally to provide visual feedback
/// when the button is pressed, ensuring a better user experience.
///
/// Usage:
/// - Wrap the icon button with this widget to display a badge (e.g., notification count).
/// - The widget handles tap events and updates its visual state accordingly.
class BadgeIconButton extends StatefulWidget {
  final String? icon;
  final CarbonTopBarActionBadge? badge;
  final VoidCallback? onPressed;

  const BadgeIconButton({super.key, this.icon, this.badge, this.onPressed});

  @override
  State<BadgeIconButton> createState() => _BadgeIconButtonState();
}

class _BadgeIconButtonState extends State<BadgeIconButton> {
  bool _isPressed = false;
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final buttonStateDeterminer = CarbonButtonControlStateDeterminer(
      enabled: widget.onPressed != null,
      isPressed: _isPressed,
      isHovered: _isHovered,
      isLoading: false,
    );
    final buttonState = buttonStateDeterminer.determineControlState();

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        child: Center(
          child: CarbonButton.iconWithBadge(
            appearance: CarbonButtonAppearance.minimal,
            icon: CarbonIcon(widget.icon ?? ""),
            onPressed: widget.onPressed,
            badge: widget.badge,
            buttonState: buttonState,
          ),
        ),
      ),
    );
  }
}
