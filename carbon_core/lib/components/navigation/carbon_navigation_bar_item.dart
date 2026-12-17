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
/// {@category Navigation}
library;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:carbon_core/components/badge/carbon_badge.dart';
import 'package:carbon_core/components/common/carbon_icon_status.dart';
import 'package:carbon_core/components/navigation/internal/carbon_navigation_bar_a11y.dart';
import 'package:carbon_core/components/navigation/internal/carbon_navigation_bar_indicator_animation.dart';
import 'package:carbon_core/components/navigation/internal/carbon_navigation_bar_state.dart';
import 'package:carbon_core/components/navigation/internal/carbon_navigation_bar_status_modifier.dart';
import 'package:carbon_core/components/utilities/badge_border_utils.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:carbon_theme_contract/theme/tokens/components/carbon_bar_tokens.dart';

/// A single destination in an Carbon bottom navigation component.
///
/// Used by [CarbonNavigationBar] (Material/Android) and [CarbonTabBar] (iOS).
/// Each item has an icon, a label, and an optional badge. Visual appearance
/// adapts to the [CarbonNavigationBarControlState] (enabled/hovered/pressed/focused).
///
/// ```dart
/// CarbonNavigationBarItem(icon: 'assets/home.svg', label: 'Home');
///
/// // With badge:
/// CarbonNavigationBarItem(
///   icon: 'assets/home.svg',
///   label: 'Home',
///   badge: CarbonNavigationBarItemBadge(contentDescription: 'Notifications', count: 3),
/// );
/// ```
class CarbonNavigationBarItem {
  /// Path to the SVG icon asset.
  final String icon;

  /// Text label of the navigation item.
  final String label;

  /// Optional badge displayed over the icon.
  final CarbonNavigationBarItemBadge? badge;

  /// Creates a navigation bar item with an icon, a label, and an optional badge.
  const CarbonNavigationBarItem({
    required this.icon,
    required this.label,
    this.badge,
  });

  /// Builds the destination icon for a Material 3 [NavigationDestination], optionally wrapped
  /// with an [CarbonBadge].
  ///
  /// Parameters:
  /// - [context] : BuildContext to access theme tokens (sizes, colors).
  /// - [assetName] : The SVG asset path to render.
  /// - [modifier] : [CarbonNavigationBarStatusModifier] used to resolve the icon color from state.
  /// - [controlState] : [CarbonNavigationBarControlState] used to resolve colors for the icon.
  /// - [badge] : Optional [CarbonNavigationBarItemBadge] displayed on top of the icon.
  /// - [isSelected] : Whether the destination is currently selected.
  ///
  /// Returns a [Widget] that contains the SVG icon, optionally wrapped with an [CarbonBadge]
  /// when [badge] is provided.
  Widget _buildBadgeIconNavigationDestination(
    BuildContext context,
    String assetName,
    CarbonNavigationBarStatusModifier modifier,
    CarbonNavigationBarControlState controlState,
    CarbonNavigationBarItemBadge? badge, {
    required bool isSelected,
  }) {
    final widgetIcon = SvgPicture.asset(
      excludeFromSemantics: true,
      assetName,
      fit: BoxFit.contain,
      height: 26,
      width: 26,
      colorFilter: ColorFilter.mode(
        modifier.getTextIconItemColor(controlState, isSelected),
        BlendMode.srcIn,
      ),
    );

    if (badge == null) return widgetIcon;

    return buildBadgeWithBorder(
      context: context,
      hasCount: badge.hasCount,
      child: CarbonBadge.count(
        // The badge semantic label is handled by the parent Semantics node
        // in toNavigationDestination to control the TalkBack reading order.
        semanticsLabel: null,
        label: badge.count.toString(),
        status: Negative(),
        size: badge.hasCount ? CarbonBadgeSize.medium : CarbonBadgeSize.xsmall,
        child: widgetIcon,
      ),
    );
  }

  /// Builds the top indicator shown above the icon.
  ///
  /// [index] is used to generate a unique [ValueKey] per item.
  /// [externalController] is optional and used on iOS to survive tab rebuilds.
  Widget _buildTopIndicatorBar(
    BuildContext context,
    CarbonBarTokens bar,
    bool isSelected,
    CarbonNavigationBarControlState controlState,
    int index, {
    AnimationController? externalController, // Optional for iOS
  }) {
    final navigationBarStatusModifier = CarbonNavigationBarStatusModifier(
      context,
    );

    return CarbonAnimatedIndicator(
      key: ValueKey('indicator_$index'),
      isSelected: isSelected,
      color: navigationBarStatusModifier.getIndicatorBarColor(controlState),
      thickness: bar.sizeHeightCurrentIndicatorCustom,
      tabWidth: bar.sizeWidthCurrentIndicatorCustomTop,
      borderRadius: bar.borderRadiusCurrentIndicatorCustomTop,
      animationDuration:
          (MediaQuery.disableAnimationsOf(context) ||
              View.of(context)
                  .platformDispatcher
                  .accessibilityFeatures
                  .reduceMotion)
          ? Duration.zero
          : motion.durationModerate02,
      externalController: externalController, // Pass external controller
    );
  }

  /// Creates the destination widget tree for this [CarbonNavigationBarItem].
  ///
  /// This is intended to be used by [CarbonNavigationBar] on Android with Material.
  /// Internally, [CarbonNavigationBar] is backed by the Material 3 [NavigationBar]
  /// and [NavigationDestination] widgets.
  ///
  /// - [context] is used to access theme tokens and layout values.
  /// - [controlState] drives icon/top-indicator colors according to the current
  ///   Carbon navigation control state.
  /// - [isSelected] indicates whether this destination is currently selected.
  /// - [index] zero-based position of this item in the navigation bar.
  /// - [total] total number of destinations in the navigation bar.
  Column toNavigationDestination(
    BuildContext context,
    CarbonNavigationBarControlState controlState, {
    required bool isSelected,
    required int index,
    required int total,
    VoidCallback? onTap,
  }) {
    final modifier = CarbonNavigationBarStatusModifier(context);
    final bar = CarbonTheme.of(context).componentsTokens(context).bar;

    // Builds the full TalkBack label: "Label[, badge], Tab X of Y"
    final localizations = MaterialLocalizations.of(context);
    final contentLabel = CarbonNavigationBarA11y.buildTabSemanticLabel(
      label,
      badge,
    );
    final fullSemanticLabel =
        '$contentLabel, ${localizations.tabLabel(tabIndex: index + 1, tabCount: total)}';

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Android: no external controller, uses internal animation
        _buildTopIndicatorBar(context, bar, isSelected, controlState, index),
        Flexible(
          child: Semantics(
            // Override NavigationDestination's internal semantics to enforce
            // the correct reading order: "Label[, badge], Tab X of Y".
            // onTap restores the activation action lost by ExcludeSemantics.
            label: fullSemanticLabel,
            selected: isSelected,
            onTap: onTap,
            child: ExcludeSemantics(
              // Suppresses NavigationDestination's own semantic nodes,
              // which would otherwise produce a wrong TalkBack reading order.
              child: NavigationDestination(
                label: label,
                icon: _buildBadgeIconNavigationDestination(
                  context,
                  icon,
                  modifier,
                  controlState,
                  badge,
                  isSelected: isSelected,
                ),
                selectedIcon: _buildBadgeIconNavigationDestination(
                  context,
                  icon,
                  modifier,
                  controlState,
                  badge,
                  isSelected: isSelected,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Creates a [BottomNavigationBarItem] for this [CarbonNavigationBarItem].
  ///
  /// This is intended to be used by [CarbonTabBar], which is backed by Cupertino's
  /// [CupertinoTabBar] (iOS-style tab bar) and therefore expects a list of
  /// [BottomNavigationBarItem].
  ///
  /// Semantics for VoiceOver are intentionally **not** set here.
  /// They are managed at the [CarbonTabBar] level via a [Stack] overlay of
  /// transparent [Semantics] widgets positioned over each tab item, so that
  /// VoiceOver sees exactly one node per tab announcing:
  /// "Label[, badge], Tab X of Y".
  ///
  /// - [context] : BuildContext to access theme and layout.
  /// - [controlState] to drive icon/top-indicator colors.
  /// - [isSelected] for the destination selection state.
  /// - [index] zero-based position of this item in the tab bar.
  /// - [externalController] optional [AnimationController] managed by the
  ///   parent [CarbonTabBar] to survive tab rebuilds on iOS.
  BottomNavigationBarItem toBottomNavigationBarItem(
    BuildContext context,
    CarbonNavigationBarControlState controlState, {
    required bool isSelected,
    required int index,
    AnimationController? externalController,
  }) {
    final modifier = CarbonNavigationBarStatusModifier(context);

    // Build the raw icon widget.
    // All semantics are suppressed here — VoiceOver nodes are managed by
    // the CarbonTabBar Stack overlay to guarantee a single node per tab.
    final iconWidget = ExcludeSemantics(
      child: _buildBadgeIconBottomNavigationBarItem(
        context,
        icon,
        modifier,
        controlState,
        badge,
        isSelected: isSelected,
        index: index,
        externalController: externalController,
      ),
    );

    return BottomNavigationBarItem(
      // Keep the real label for visual display under the icon.
      label: label,
      // All semantics suppressed — managed by CarbonTabBar Stack overlay.
      icon: iconWidget,
      activeIcon: iconWidget,
    );
  }

  /// Builds the tab bar icon for a [BottomNavigationBarItem] (used by [CupertinoTabBar]),
  /// including the optional top indicator and an optional [CarbonBadge].
  ///
  /// Parameters:
  /// - [context] : BuildContext to access theme tokens (sizes, bar tokens).
  /// - [assetName] : The SVG asset path to render.
  /// - [modifier] : [CarbonNavigationBarStatusModifier] used to resolve icon color from state.
  /// - [controlState] : [CarbonNavigationBarControlState] used to resolve colors for the icon
  ///   and the top indicator.
  /// - [badge] : Optional [CarbonNavigationBarItemBadge] displayed on top of the icon.
  /// - [isSelected] : Whether the item is currently selected.
  ///
  /// Returns a [Widget] that contains:
  /// - the top indicator (visible only when [isSelected] is true),
  /// - and the SVG icon, optionally wrapped with an [CarbonBadge].
  Widget _buildBadgeIconBottomNavigationBarItem(
    BuildContext context,
    String assetName,
    CarbonNavigationBarStatusModifier modifier,
    CarbonNavigationBarControlState controlState,
    CarbonNavigationBarItemBadge? badge, {
    required bool isSelected,
    required int index,
    AnimationController? externalController, // Optional for iOS
  }) {
    final bar = CarbonTheme.of(context).componentsTokens(context).bar;
    final widgetIcon = SvgPicture.asset(
      excludeFromSemantics: true,
      assetName,
      fit: BoxFit.contain,
      height: 26,
      width: 26,
      colorFilter: ColorFilter.mode(
        modifier.getTextIconItemColor(controlState, isSelected),
        BlendMode.srcIn,
      ),
    );

    final children = <Widget>[
      // iOS: pass external controller to survive rebuilds
      _buildTopIndicatorBar(
        context,
        bar,
        isSelected,
        controlState,
        index,
        externalController: externalController,
      ),
      const SizedBox(height: 2),
      badge != null
          ? buildBadgeWithBorder(
              context: context,
              hasCount: badge.hasCount,
              child: CarbonBadge.count(
                // All semantics suppressed — managed by CarbonTabBar Stack overlay.
                semanticsLabel: null,
                label: badge.count.toString(),
                status: Negative(),
                size: badge.hasCount
                    ? CarbonBadgeSize.medium
                    : CarbonBadgeSize.xsmall,
                child: widgetIcon,
              ),
            )
          : widgetIcon,
    ];

    return Column(children: children);
  }
}

/// An optional badge attached to a navigation item.
///
/// [contentDescription] is the semantic text announced by screen readers.
/// [count] is the optional numeric value displayed inside the badge.
///
/// ```dart
/// CarbonNavigationBarItemBadge(contentDescription: 'Unread messages', count: 5);
/// ```

class CarbonNavigationBarItemBadge {
  /// Semantic description for accessibility.
  final String contentDescription;

  /// Optional count displayed inside the badge.
  final int? count;

  /// Creates a badge for a navigation bar item.
  const CarbonNavigationBarItemBadge({
    required this.contentDescription,
    this.count,
  });

  /// Returns true if the badge has a numeric count.
  bool get hasCount => count != null;
}
