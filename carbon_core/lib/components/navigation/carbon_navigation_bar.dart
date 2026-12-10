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
import 'package:carbon_core/components/control/internal/interaction/carbon_inherited_interaction_model.dart';
import 'package:carbon_core/components/navigation/internal/carbon_navigation_bar_background_modifier.dart';
import 'package:carbon_core/components/navigation/internal/carbon_navigation_bar_border_modifier.dart';
import 'package:carbon_core/components/navigation/internal/carbon_navigation_bar_state.dart';
import 'package:carbon_core/components/navigation/internal/carbon_navigation_bar_status_modifier.dart';
import 'package:carbon_core/components/navigation/carbon_navigation_bar_item.dart';
import 'package:carbon_global_raw_tokens/font_raw_tokens.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Height of the Carbon Navigation Bar.
const double _carbonNavigationBarHeight = 80.0;

/// [Carbon Navigation Bar design guidelines](https://r.orange.fr/r/S-carbon-doc-android-navigation-bar)
///
/// **Reference design version: 1.0.0**
///
/// The Navigation bar (aka Bottom navigation bar on Material 2) provides access to an app’s primary destinations using 3 to 5 persistent tabs.
/// Each destination is represented by an icon and optionally a text label. Positioned at the bottom of the screen, it supports quick switching
/// between top-level sections, following Material Design navigation patterns.
///
/// This widget is backed by the Material 3 [NavigationBar] (Android/Material-style bottom navigation)
/// and expects a list of destination widgets built from Carbon items
/// (see [CarbonNavigationBarItem.toNavigationDestination]).
///
/// The bar can be **opaque or translucent**.
/// [CarbonNavigationBar] default appearance is opaque but, if you need a translucent blurred as specified on Carbon design side.
/// To do this, use [CarbonNavigationBar] with translucent parameter set to true and :
/// * Avoid wrapping the body in a [SafeArea] as the content must scroll behind the [CarbonNavigationBar] to be visible through the blur.
/// * Set the [Scaffold.extendBody] property to `true`.
///
/// Example of code:
///
/// ```dart
/// return Scaffold(
///   extendBody: true,
///   bottomNavigationBar: CarbonNavigationBar(...),
///   body: MyScrollableContent(),
/// );
/// ```
///
/// ### Parameters:
/// - [destinations]: The list of [CarbonNavigationBarItem] to display.
/// - [translucent]: If true, renders a translucent background; otherwise opaque.
/// - [selectedIndex]: The index of the initially selected item.
/// - [onDestinationSelected]: Callback triggered when a destination is tapped, returns the index.
///
/// ### Example usage:
///
/// **Default navigation bar with 3 items:**
/// ```dart
/// CarbonNavigationBar(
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
/// **Navigation bar without translucency:**
/// ```dart
/// CarbonNavigationBar(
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
class CarbonNavigationBar extends StatefulWidget {
  /// The list of items displayed in the bar (icons, labels, optional badge).
  final List<CarbonNavigationBarItem> destinations;

  /// If true, the navigation bar has a translucent background.
  final bool translucent;

  /// The index of the initially selected item.
  final int selectedIndex;

  /// Callback invoked when a navigation item is tapped.
  final ValueChanged<int>? onDestinationSelected;

  /// Creates an Carbon Navigation Bar with configurable items, transparency, and callbacks.
  const CarbonNavigationBar({
    super.key,
    required this.destinations,
    this.translucent = false,
    this.selectedIndex = 0,
    this.onDestinationSelected,
  });

  @override
  State<CarbonNavigationBar> createState() => _CarbonNavigationBarState();
}

/// State for [CarbonNavigationBar], managing selected index and interaction states.
class _CarbonNavigationBarState extends State<CarbonNavigationBar> {
  /// Tracks the currently selected index.
  int _selectedIndex = 0;

  /// Initializes the selected index from the widget's [currentIndex].
  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex.clamp(
      0,
      widget.destinations.length - 1,
    );
  }

  /// Updates the selected index if [currentIndex] changes.
  @override
  void didUpdateWidget(covariant CarbonNavigationBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedIndex != oldWidget.selectedIndex) {
      _selectedIndex = widget.selectedIndex.clamp(
        0,
        widget.destinations.length - 1,
      );
    }
  }

  /// Builds the navigation bar with dynamic label and icon colors and a custom indicator shape.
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
      enabled: widget.onDestinationSelected != null,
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

    final safeIndex = _selectedIndex.clamp(0, widget.destinations.length - 1);

    return ClipRect(
      child: BackdropFilter(
        filter: navigationBarBorderModifier.getBlurNavigationBar(),
        child: Container(
          decoration: BoxDecoration(
            border: navigationBarBorderModifier.getBorderNavigationBar(),
          ),
          child: NavigationBar(
            height: _carbonNavigationBarHeight,
            selectedIndex: safeIndex,
            // `indicatorColor` paints the Material 3 active indicator behind the selected destination.
            indicatorColor: navigationBarModifier.getMaterialIndicatorBarColor(
              barControlState,
              widget.onDestinationSelected != null,
            ),
            // `overlayColor` is the transient ink overlay used for interaction feedback (pressed/hovered/focused),
            // resolved per destination via `WidgetState`.
            overlayColor: WidgetStateProperty.resolveWith<Color>((states) {
              final isSelected = states.contains(WidgetState.selected);
              return navigationBarModifier.getMaterialIndicatorBarColor(
                barControlState,
                isSelected,
              );
            }),
            backgroundColor: navigationBarBgModifier.getBackgroundColor(
              widget.translucent,
            ),
            // Label text style resolved per destination via `WidgetState` (at minimum selected/unselected).
            labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((
              states,
            ) {
              final isSelected = states.contains(WidgetState.selected);
              return TextStyle(
                color: navigationBarModifier.getTextIconItemColor(
                  barControlState,
                  isSelected,
                ),
                overflow: TextOverflow.ellipsis,
                fontFamily: CarbonTheme.of(context).fontFamily,
              ).copyWith(fontSize: FontRawTokens.fontSize150);
            }),
            destinations: List.generate(
              widget.destinations.length,
              (index) => widget.destinations[index].toNavigationDestination(
                context,
                barControlState,
                isSelected: index == safeIndex,
                index: index,
                total: widget.destinations.length,
                onTap: () {
                  if (index == safeIndex) return;
                  setState(() => _selectedIndex = index);
                  widget.onDestinationSelected?.call(index);
                },
              ),
            ),
            onDestinationSelected: (index) {
              if (index == safeIndex) return;
              setState(() => _selectedIndex = index);
              widget.onDestinationSelected?.call(index);
            },
          ),
        ),
      ),
    );
  }
}
