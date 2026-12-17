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
/// TopBar (Cupertino implementation).
///
/// {@category TopBar}
library;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:carbon_core/components/top_bar/internal/carbon_toolbar_top_action_modifier.dart';
import 'package:carbon_core/components/top_bar/internal/carbon_top_bar_style_modifier.dart';
import 'package:carbon_core/components/top_bar/carbon_top_bar.dart';
import 'package:carbon_core/components/top_bar/carbon_top_bar_action_config.dart';
import 'package:carbon_global_raw_tokens/dimension_raw_tokens.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// [Carbon iOS tool bar top design guidelines](https://r.orange.fr/r/S-carbon-doc-ios-tool-bar-top)
///
/// **Reference design version : 1.0.0**
///
/// The Toolbar top sits at the top of the screen and provides contextual information
/// and controls related to the current view. It typically displays the page title,
/// and may include navigation actions such as “Back,” as well as supplementary actions like menus.
///
/// CarbonToolbarTop default appearance is opaque but, if you need a translucent blurred toolbar top as specified on Carbon design side.
/// To do this, use CarbonToolbarTop with translucent parameter set to true and avoid wrapping the body in a [SafeArea] as the content
/// must scroll behind the toolbar top to be visible through the blur.
///
/// ### Parameters:
/// - [style]: The style of the the toolbar top, only supports `small` and `large` sizes.
/// Defaults to [CarbonTopBarSize.small]. Throws [AssertionError] if `medium` is used.
///
/// - [title]: The title displayed in the toolbar top. Optional.
/// - [translucent]: Whether the toolbar top should be translucent.. Defaults to false.
/// - [leadingActions]: A list of actions [CarbonTopBarActionConfig] displayed on the leading side (left). Optional.
/// - [trailingActions]: A list of actions [CarbonTopBarActionConfig] displayed on the trailing side (right). Optional.
///
/// ### Action Guidelines:
///
/// - **Back Action**: When using `CarbonTopBarActionConfig.back`, if the `previousPageTitle`
///   is too long (more than 12 characters), it will automatically be replaced by the default localized "Back" label
///   to maintain a clean layout, following iOS design conventions.
///
/// - **Text Actions**: For actions created with `CarbonTopBarActionConfig.text`, it is recommended to
///   use short, concise labels (e.g., "Done", "Edit"). Long labels may be truncated or cause layout issues.
///
/// ### Example of code:
///
/// ```dart
/// CarbonToolbarTop(
///   style: CarbonTopBarSize.small,
///   title: 'Profile',
///   translucent: true,
///   leadingActions: [
///       CarbonTopBarActionConfig.back(
///         previousPageTitle: 'Settings', // Shows: "← Settings"
///         onActionPressed: () => Navigator.of(context).pop(),
///       ),
///     ],
///     trailingActions: [
///       CarbonTopBarActionConfig.icon(
///         customIcon: "assets/icons/settings.svg",
///         contentDescription: "Settings",
///         onActionPressed: () {
///           // Handle settings action
///         },
///       ),
///     ],
/// )
/// ```
///
class CarbonToolbarTop extends StatefulWidget implements PreferredSizeWidget {
  final CarbonTopBarSize? style;
  final String? title;
  final bool translucent;
  final List<CarbonTopBarActionConfig>? leadingActions;
  final List<CarbonTopBarActionConfig>? trailingActions;

  const CarbonToolbarTop({
    super.key,
    this.style = CarbonTopBarSize.small,
    this.title,
    this.translucent = false,
    this.leadingActions,
    this.trailingActions,
  }) : assert(
         style != CarbonTopBarSize.medium,
         'CarbonToolbarTop does not support the medium style. Use small or large.',
       );

  @override
  State<CarbonToolbarTop> createState() => _CarbonToolbarTopState();

  @override
  Size get preferredSize => CupertinoNavigationBar().preferredSize;
  static Size get getPreferredSize => CupertinoNavigationBar().preferredSize;
}

class _CarbonToolbarTopState extends State<CarbonToolbarTop> {
  @override
  Widget build(BuildContext context) {
    final actionModifier = CarbonToolbarTopActionModifier(context);
    final styleModifier = CarbonTopBarStyleModifier(context);
    final leadingActions =
        widget.leadingActions
            ?.map((config) => config.buildToolbarTopAction(context, true))
            .toList() ??
        [];
    final trailingActions =
        widget.trailingActions
            ?.map((config) => config.buildToolbarTopAction(context, false))
            .toList() ??
        [];

    if (widget.style == CarbonTopBarSize.large) {
      return _buildLargeToolbarTop(
        actionModifier,
        styleModifier,
        leadingActions,
        trailingActions,
      );
    } else {
      return _buildDefaultToolbarTop(
        context,
        actionModifier,
        styleModifier,
        leadingActions,
        trailingActions,
      );
    }
  }

  /// Builds the default (small) toolbar top using a Cupertino navigation bar.
  ///
  /// This version is used when the large title style is not required and provides:
  /// - A blur effect behind the app bar
  /// - A centered title with ellipsis overflow handling
  /// - Custom background color and bottom border styling
  /// - Leading and trailing actions provided by the action modifier
  ///
  Widget _buildDefaultToolbarTop(
    BuildContext context,
    CarbonToolbarTopActionModifier actionModifier,
    CarbonTopBarStyleModifier styleModifier,
    List<Widget> leadingActions,
    List<Widget> trailingActions,
  ) {
    final colorToken = CarbonTheme.of(context).colorScheme(context);
    return ClipRect(
      child: BackdropFilter(
        filter: styleModifier.getBlurEffect(),
        child: SizedBox(
          child: CupertinoNavigationBar(
            transitionBetweenRoutes: false,
            padding: EdgeInsetsDirectional.zero,
            middle: Text(
              textAlign: TextAlign.center,
              widget.title ?? "",
              style:
                  TextStyle(
                    color: CarbonTheme.of(context)
                        .colorScheme(context)
                        .contentDefault,
                    overflow: TextOverflow.ellipsis,
                    fontFamily: CarbonTheme.of(context).fontFamily,
                  ).copyWith(
                    letterSpacing: -0.43,
                    fontSize:
                        DimensionRawTokens.dimension200 +
                        DimensionRawTokens.dimensionOutOfSystem25,
                  ),
            ),
            automaticBackgroundVisibility: false,
            automaticallyImplyLeading: false,
            backgroundColor: styleModifier.getBackgroundColor(
              widget.translucent,
            ),
            border: Border(bottom: BorderSide(color: colorToken.borderMinimal)),
            leading: _buildActionSection(
              actionModifier,
              true,
              widget.leadingActions,
              leadingActions,
            ),
            trailing: _buildActionSection(
              actionModifier,
              false,
              widget.trailingActions,
              trailingActions,
            ),
          ),
        ),
      ),
    );
  }

  /// Builds a large-style toolbar top using a Cupertino navigation bar.
  ///
  /// This widget is mainly used for iOS-style large titles and supports:
  /// - A blur effect behind the app bar
  /// - Custom background color and border styling
  /// - Leading and trailing actions provided by the action modifier
  /// - A large title
  ///
  Widget _buildLargeToolbarTop(
    CarbonToolbarTopActionModifier actionModifier,
    CarbonTopBarStyleModifier styleModifier,
    List<Widget> leadingActions,
    List<Widget> trailingActions,
  ) {
    final colorToken = CarbonTheme.of(context).colorScheme(context);
    final typographyTokens = CarbonTheme.of(context).typographyTokens;

    final leadingActions = List.generate(
      widget.leadingActions!.length,
      (index) =>
          widget.leadingActions![index].buildToolbarTopAction(context, true),
    );

    final trailingActions = List.generate(
      widget.trailingActions!.length,
      (index) =>
          widget.trailingActions![index].buildToolbarTopAction(context, false),
    );
    return ClipRect(
      child: BackdropFilter(
        filter: styleModifier.getBlurEffect(),
        child: CupertinoNavigationBar.large(
          padding: EdgeInsetsDirectional.zero,
          transitionBetweenRoutes: false,
          largeTitle: Text(
            widget.title ?? "",
            style: typographyTokens
                .typeDisplayMedium(context)
                .copyWith(
                  color: colorToken.contentDefault,
                  fontSize:
                      DimensionRawTokens.dimension400 +
                      DimensionRawTokens.dimensionOutOfSystem50,
                  letterSpacing: 0.4,
                ),
          ),
          automaticBackgroundVisibility: false,
          backgroundColor: styleModifier.getBackgroundColor(widget.translucent),
          border: styleModifier.getBorder(),
          leading: _buildActionSection(
            actionModifier,
            true,
            widget.leadingActions,
            leadingActions,
          ),
          trailing: _buildActionSection(
            actionModifier,
            false,
            widget.trailingActions,
            trailingActions,
          ),
          automaticallyImplyLeading: false,
        ),
      ),
    );
  }

  /// Builds an action section for the toolbar with position-specific padding.
  ///
  /// Creates a padded row of toolbar actions based on their position (leading or trailing).
  /// The padding differs depending on the position: 8px for leading, 16px for trailing.
  ///
  /// Parameters:
  /// - [actionModifier]: Modifier that generates the toolbar actions
  /// - [isLeading]: Whether actions are positioned at the start (true) or end (false)
  /// - [configs]: Optional list of action configurations
  /// - [actions]: List of action widgets to display
  ///
  /// Returns a [Widget] containing the positioned and padded actions.
  Widget _buildActionSection(
    CarbonToolbarTopActionModifier actionModifier,
    bool isLeading,
    List<CarbonTopBarActionConfig>? configs,
    List<Widget> actions,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children:
          actionModifier.getToolBarActions(isLeading, configs, actions) ?? [],
    );
  }
}
