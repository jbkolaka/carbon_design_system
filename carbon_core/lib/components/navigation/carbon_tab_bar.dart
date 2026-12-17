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

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/control/internal/interaction/carbon_inherited_interaction_model.dart';
import 'package:carbon_core/components/navigation/internal/carbon_navigation_bar_a11y.dart';
import 'package:carbon_core/components/navigation/internal/carbon_navigation_bar_background_modifier.dart';
import 'package:carbon_core/components/navigation/internal/carbon_navigation_bar_border_modifier.dart';
import 'package:carbon_core/components/navigation/internal/carbon_navigation_bar_state.dart';
import 'package:carbon_core/components/navigation/internal/carbon_navigation_bar_status_modifier.dart';
import 'package:carbon_core/components/navigation/carbon_navigation_bar_item.dart';
import 'package:carbon_global_raw_tokens/dimension_raw_tokens.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:carbon_theme_contract/carbon_theme.dart';

/// [Carbon Tab Bar design guidelines](https://r.orange.fr/r/S-carbon-doc-ios-tab-bar)
///
/// **Reference design version: 1.0.0**
///
/// The Tab bar is a system navigation component positioned at the bottom of the screen.
/// It allows users to switch between the primary sections of an app.
/// Each tab is represented by an icon, optionally paired with a label,
/// and maintains persistent visibility across top-level destinations.
///
/// This widget is backed by Cupertino's [CupertinoTabBar] (iOS-style bottom tab bar)
/// and expects a list of [BottomNavigationBarItem] built from Carbon destinations
/// (see [CarbonNavigationBarItem.toBottomNavigationBarItem]).
///
/// The bar can be **opaque or translucent**. [CarbonTabBar] default appearance is opaque.
/// If you need a translucent blurred background as specified by Carbon design:
/// * Avoid wrapping the body in a [SafeArea] as the content must scroll behind the bar
///   to be visible through the blur.
/// * Set the [Scaffold.extendBody] property to `true`.
///
/// Example of code:
///
/// ```dart
/// return Scaffold(
///   extendBody: true,
///   bottomNavigationBar: CarbonTabBar(...),
///   body: MyScrollableContent(),
/// );
/// ```
///
/// ### Parameters:
/// - [items]: The list of [CarbonNavigationBarItem] to display.
/// - [translucent]: If true, renders a translucent background; otherwise opaque.
/// - [currentIndex]: The index of the initially selected item.
/// - [onTap]: Callback triggered when a destination is tapped, returns the index.
///
/// ### Example usage:
///
/// **Default tab bar with 3 items:**
/// ```dart
/// CarbonTabBar(
///   destinations: [
///     CarbonNavigationBarItem(icon: 'assets/home.svg', label: 'Home'),
///     CarbonNavigationBarItem(icon: 'assets/search.svg', label: 'Search'),
///     CarbonNavigationBarItem(icon: 'assets/profile.svg', label: 'Profile'),
///   ],
///   selectedIndex: 0,
///   translucent: true,
///   onDestinationSelected: (index) {
///     print('Selected item: $index');
///   },
/// );
/// ```
///
/// **Tab bar without translucency:**
/// ```dart
/// CarbonTabBar(
///   destinations: [
///     CarbonNavigationBarItem(icon: 'assets/home.svg', label: 'Home'),
///     CarbonNavigationBarItem(icon: 'assets/search.svg', label: 'Search'),
///   ],
///   selectedIndex: 0,
///   translucent: false,
///   onDestinationSelected: (index) {
///     print('Selected item: $index');
///   },
/// );
/// ```
class CarbonTabBar extends StatefulWidget {
  /// The list of items displayed in the bar (icons, labels, optional badge).
  final List<CarbonNavigationBarItem> items;

  /// If true, the navigation bar has a translucent background.
  final bool translucent;

  /// The index of the initially selected item.
  final int currentIndex;

  /// Callback invoked when a navigation item is tapped.
  final ValueChanged<int>? onTap;

  /// Creates an Carbon Tab Bar with configurable items, transparency, and callbacks.
  const CarbonTabBar({
    super.key,
    required this.items,
    this.translucent = false,
    this.currentIndex = 0,
    this.onTap,
  });

  @override
  State<CarbonTabBar> createState() => _CarbonTabBarState();
}

class _CarbonTabBarState extends State<CarbonTabBar>
    with TickerProviderStateMixin {
  // TickerProviderStateMixin for multiple controllers

  int _selectedIndex = 0;
  bool _reduceMotion = false;

  /// One AnimationController per tab, managed by the parent to survive rebuilds.
  late List<AnimationController> _indicatorControllers;

  bool _shouldDisableAnimations() {
    if (MediaQuery.disableAnimationsOf(context)) return true;
    return View.of(context)
        .platformDispatcher
        .accessibilityFeatures
        .reduceMotion;
  }

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.currentIndex.clamp(0, widget.items.length - 1);

    /// Create one controller per tab with correct initial value.
    _indicatorControllers = List.generate(
      widget.items.length,
      (index) => AnimationController(
        duration: motion.durationModerate02,
        vsync: this,
        value: index == _selectedIndex
            ? 1.0
            : 0.0, // No animation on first render
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduceMotion = _shouldDisableAnimations();
    if (reduceMotion == _reduceMotion) return;
    _reduceMotion = reduceMotion;
    if (_reduceMotion) {
      for (var i = 0; i < _indicatorControllers.length; i++) {
        _indicatorControllers[i].value = i == _selectedIndex ? 1.0 : 0.0;
      }
    }
  }

  /// Updates the selected index if [currentIndex] changes.
  @override
  void didUpdateWidget(covariant CarbonTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.currentIndex != oldWidget.currentIndex) {
      _animateToIndex(widget.currentIndex.clamp(0, widget.items.length - 1));
    }
    // Recreate controllers if the number of items has changed
    if (widget.items.length != oldWidget.items.length) {
      _rebuildControllers();
    }
  }

  /// Recreates all animation controllers when the number of items changes.
  void _rebuildControllers() {
    // Dispose old controllers
    for (final controller in _indicatorControllers) {
      controller.dispose();
    }
    // Create new controllers
    _indicatorControllers = List.generate(
      widget.items.length,
      (index) => AnimationController(
        duration: motion.durationModerate02,
        vsync: this,
        value: index == _selectedIndex ? 1.0 : 0.0,
      ),
    );
  }

  /// Animates the indicator from the old selected tab to the new one.
  void _animateToIndex(int newIndex) {
    if (newIndex == _selectedIndex) return;

    if (_reduceMotion) {
      _indicatorControllers[_selectedIndex].value = 0.0;
      _indicatorControllers[newIndex].value = 1.0;
      setState(() {
        _selectedIndex = newIndex;
      });
      return;
    }

    // Animate out the previously selected tab
    _indicatorControllers[_selectedIndex].animateTo(
      0.0,
      duration: motion.durationModerate02,
      curve: motion.motion(
        motion.EasingName.standard,
        motion.EasingMode.productive,
      ),
    );

    // Animate in the newly selected tab
    _indicatorControllers[newIndex].animateTo(
      1.0,
      duration: motion.durationModerate02,
      curve: motion.motion(
        motion.EasingName.standard,
        motion.EasingMode.productive,
      ),
    );

    setState(() {
      _selectedIndex = newIndex;
    });
  }

  @override
  void dispose() {
    // Dispose all controllers
    for (final controller in _indicatorControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final interactionModelHover = CarbonInheritedInteractionModel.of(
      context,
      InteractionAspect.hover,
    );
    final interactionModelPressed = CarbonInheritedInteractionModel.of(
      context,
      InteractionAspect.pressed,
    );
    final interactionModelFocused = CarbonInheritedInteractionModel.of(
      context,
      InteractionAspect.focused,
    );

    final isHovered = interactionModelHover?.state.isHovered ?? false;
    final isPressed = interactionModelPressed?.state.isPressed ?? false;
    final isFocused = interactionModelFocused?.state.isFocused ?? false;

    final barStateDeterminer = CarbonNavigationBarControlStateDeterminer(
      enabled: widget.onTap != null,
      isPressed: isPressed,
      isHovered: isHovered,
      isFocused: isFocused,
    );

    final barControlState = barStateDeterminer.determineControlState();
    final navigationBarModifier = CarbonNavigationBarStatusModifier(context);
    final navigationBarBgModifier = CarbonNavigationBarBackgroundColorModifier(
      context,
    );
    final navigationBarBorderModifier = CarbonNavigationBarBorderModifier(
      context,
    );

    final safeIndex = _selectedIndex.clamp(0, widget.items.length - 1);
    final total = widget.items.length;

    // Get the existing Cupertino theme to avoid overwriting other styles.
    final existingCupertinoTheme = CupertinoTheme.of(context);

    // Pre-compute full VoiceOver labels for each tab.
    // "Label[, badge], Tab X of Y"
    final localizations = MaterialLocalizations.of(context);
    final semanticLabels = List.generate(total, (index) {
      final contentLabel = CarbonNavigationBarA11y.buildTabSemanticLabel(
        widget.items[index].label,
        widget.items[index].badge,
      );
      return '$contentLabel, ${localizations.tabLabel(tabIndex: index + 1, tabCount: total)}';
    });

    // Cap text scale at 160 % to prevent icon / label / badge overlap at very
    // large accessibility text sizes on iOS.
    return MediaQuery(
      data: MediaQuery.of(context)
          .copyWith(textScaler: clampNavBarTextScaler(context)),
      child: CupertinoTheme(
        data: existingCupertinoTheme.copyWith(
          textTheme: existingCupertinoTheme.textTheme.copyWith(
            tabLabelTextStyle:
                TextStyle(
                  overflow: TextOverflow.ellipsis,
                  fontFamily: CarbonTheme.of(context).fontFamily,
                ).copyWith(
                  fontSize: DimensionRawTokens.dimensionOutOfSystem250,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
        child: ClipRect(
          child: BackdropFilter(
            filter: navigationBarBorderModifier.getBlurNavigationBar(),
            // Stack overlays transparent Semantics widgets on top of the
            // CupertinoTabBar to provide a single VoiceOver node per tab.
            //
            // Why a Stack overlay?
            // CupertinoTabBar creates its own semantic nodes (icon + label
            // as separate nodes). There is no public API to suppress or
            // replace them from outside. By wrapping the whole bar in an
            // ExcludeSemantics and overlaying our own Semantics nodes, we
            // guarantee VoiceOver sees exactly one node per tab with the
            // correct label: "Label[, badge], Tab X of Y".
            child: Stack(
              children: [
                // Layer 1 — visual tab bar with all native semantics suppressed.
                ExcludeSemantics(
                  child: CupertinoTabBar(
                    currentIndex: safeIndex,
                    activeColor: navigationBarModifier.getTextIconItemColor(
                      barControlState,
                      true,
                    ),
                    inactiveColor: navigationBarModifier.getTextIconItemColor(
                      barControlState,
                      false,
                    ),
                    border: navigationBarBorderModifier
                        .getBorderNavigationBar(),
                    backgroundColor: navigationBarBgModifier.getBackgroundColor(
                      widget.translucent,
                    ),
                    items: List.generate(
                      total,
                      (index) => widget.items[index].toBottomNavigationBarItem(
                        context,
                        barControlState,
                        isSelected: index == safeIndex,
                        index: index,
                        // Pass the external controller for iOS animation
                        externalController: _indicatorControllers[index],
                      ),
                    ),
                    onTap: (index) {
                      if (index == safeIndex) return;
                      _animateToIndex(index); // Trigger animation from parent
                      widget.onTap?.call(index);
                    },
                  ),
                ),
                // Layer 2 — transparent Semantics overlay, one node per tab.
                //
                // Each node covers 1/N of the bar width and the full bar height.
                // It is fully transparent (no visual output) and provides the
                // single VoiceOver focus point for its tab.
                Positioned.fill(
                  child: Row(
                    children: List.generate(total, (index) {
                      return Expanded(
                        child: Semantics(
                          // Full VoiceOver label: "Label[, badge], Tab X of Y".
                          label: semanticLabels[index],
                          // Marks the tab as selected for VoiceOver.
                          selected: index == safeIndex,
                          // Provides the tap/activation action for VoiceOver.
                          onTap: () {
                            if (index == safeIndex) return;
                            _animateToIndex(index);
                            widget.onTap?.call(index);
                          },
                          // Transparent container — purely semantic, no visual output.
                          child: const SizedBox.expand(),
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
