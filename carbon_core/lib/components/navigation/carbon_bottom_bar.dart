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

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/navigation/carbon_navigation_bar.dart';
import 'package:carbon_core/components/navigation/carbon_navigation_bar_item.dart';
import 'package:carbon_core/components/navigation/carbon_tab_bar.dart';

/// Alias for [CarbonBottomBar].
///
/// Use this if you prefer a more explicit name that matches Flutter's
/// `BottomNavigationBar` terminology.
typedef CarbonBottomNavigationBar = CarbonBottomBar;

///
/// **Reference design version: 1.0.0**
///
/// A platform-adaptive Carbon bottom bar.
///
/// This widget renders:
/// - [CarbonTabBar] on iOS (backed by Cupertino's [CupertinoTabBar]),
/// - [CarbonNavigationBar] on Android (backed by the Material 3 [NavigationBar]).
///
/// It provides a single, shared API so consumers don't have to branch on platform.
///
/// ### Parameters:
/// - [destinations]: The list of [CarbonNavigationBarItem] displayed in the bar. These are
///   forwarded to either [CarbonTabBar] or [CarbonNavigationBar].
/// - [selectedIndex]: The currently selected destination index. This controls which item is
///   highlighted as active.
/// - [translucent]: When true, the underlying implementation renders a translucent (blurred)
///   background; otherwise it renders an opaque background.
/// - [onDestinationSelected]: Called with the tapped destination index. If null, the bar is
///   considered disabled.
///
/// ### Example usage:
///
/// **Using [CarbonBottomBar]:**
/// ```dart
///  CarbonBottomBar(
///     destinations: [
///       CarbonNavigationBarItem(icon: 'assets/home.svg', label: 'Home'),
///       CarbonNavigationBarItem(icon: 'assets/search.svg', label: 'Search'),
///     ],
///     selectedIndex: selectedIndex,
///     onDestinationSelected: (index) => setState(() => selectedIndex = index),
/// ),
/// ```
///
/// **Using the alias [CarbonBottomNavigationBar]:**
/// ```dart
///  CarbonBottomNavigationBar(
///     destinations: [
///       CarbonNavigationBarItem(icon: 'assets/home.svg', label: 'Home'),
///       CarbonNavigationBarItem(icon: 'assets/search.svg', label: 'Search'),
///     ],
///     selectedIndex: selectedIndex,
///     onDestinationSelected: (index) => setState(() => selectedIndex = index),
///   ),
/// ```
class CarbonBottomBar extends StatelessWidget {
  /// Creates an adaptive Carbon bottom bar.
  const CarbonBottomBar({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    this.translucent = false,
    this.onDestinationSelected,
  });

  /// The list of [CarbonNavigationBarItem] to display.
  final List<CarbonNavigationBarItem> destinations;

  /// The currently selected destination index.
  final int selectedIndex;

  /// If true, renders a translucent background; otherwise opaque.
  final bool translucent;

  /// Callback triggered when a destination is tapped (returns the tapped index).
  ///
  /// If null, the control is considered disabled.
  final ValueChanged<int>? onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      return CarbonTabBar(
        items: destinations,
        currentIndex: selectedIndex,
        translucent: translucent,
        onTap: onDestinationSelected,
      );
    }

    return CarbonNavigationBar(
      destinations: destinations,
      selectedIndex: selectedIndex,
      translucent: translucent,
      onDestinationSelected: onDestinationSelected,
    );
  }
}
