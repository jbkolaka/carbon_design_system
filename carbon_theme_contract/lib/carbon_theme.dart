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

import 'package:material_ui/material_ui.dart';
import 'package:carbon_theme_contract/carbon_theme_contract.dart';

enum CarbonThemeAspect { themeMode, onColoredSurface }

/// [CarbonTheme] is an InheritedWidget that provides a way to share the Carbon theme configuration
/// (colors, typography, etc.) and the current theme mode (light or dark) across the widget tree.
/// It replaces the default MaterialTheme in Flutter. Use it at the root of your application to
/// apply the theme to your entire app or specific parts of the widget tree.
class CarbonTheme extends InheritedModel<CarbonThemeAspect> {
  final CarbonThemeContract themeContract;
  final ThemeMode themeMode;
  final bool onColoredSurface;

  static late CarbonTheme _instance;

  /// Constructor to initialize the CarbonTheme with a theme configuration and theme mode.
  /// [themeContract] The theme configuration containing colors, typography, etc.
  /// [themeMode] The current theme mode (light or dark).
  /// [onColoredSurface] Whether the theme is applied on a colored surface.
  /// [child] The widget tree that will be wrapped by this theme.
  CarbonTheme({
    super.key,
    required this.themeContract,
    required this.themeMode,
    required this.onColoredSurface,
    required super.child,
  }) {
    _instance = this;
  }

  static ThemeMode get themeModeGlobal => _instance.themeMode;

  /// Retrieves the CarbonThemeContract from the widget tree.
  /// This allows access to the theme configuration (colors, typography, etc.).
  /// [context] The BuildContext from which to retrieve the theme.
  /// returns The [CarbonThemeContract] associated with the current context.
  static CarbonThemeContract of(BuildContext context) {
    final CarbonTheme? result = context.dependOnInheritedWidgetOfExactType<CarbonTheme>();
    assert(result != null, 'No CarbonTheme found in context!');
    return result!.themeContract;
  }

  /// Retrieves the ThemeMode from the widget tree.
  /// This allows access to the current theme mode (light or dark)..
  /// [context] The BuildContext from which to retrieve the theme.
  /// returns The [ThemeMode] associated with the current context.
  static ThemeMode? modeOf(BuildContext context) {
    return InheritedModel.inheritFrom<CarbonTheme>(context, aspect: CarbonThemeAspect.themeMode)?.themeMode;
  }

  /// Retrieves the bool from the widget tree.
  /// This allows access to the current isOnColoredSurfaceOf
  /// [context] The BuildContext from which to retrieve the theme.
  /// returns The [bool] associated with the current context.
  static bool isOnColoredSurfaceOf(BuildContext context) {
    return InheritedModel.inheritFrom<CarbonTheme>(context, aspect: CarbonThemeAspect.onColoredSurface)?.onColoredSurface ?? false;
  }

  /// Determines if the Carbon theme is currently in dark mode.
  ///
  /// This function respects overrides applied by [CarbonThemeTweak] (from `carbon_core` package).
  ///
  /// The Carbon theme can be inverted or forced to light/dark modes using [CarbonThemeTweak].
  /// The value returned by this function reflects these effective changes.
  ///
  /// If [CarbonThemeTweak] is not used in the layout hierarchy, this function returns
  /// the value based on the `themeMode` parameter of the root `CarbonTheme` widget.
  ///
  /// **Note:** To use theme tweaks, you must import `carbon_core` package which provides
  /// the [CarbonThemeTweak] widget and [CarbonThemeTweakScope].
  ///
  /// Returns `true` if the effective Carbon theme is dark, `false` otherwise.
  ///
  /// Example:
  /// ```dart
  /// final isDark = CarbonTheme.isCarbonInDarkTheme(context);
  /// ```
  static bool isCarbonInDarkTheme(BuildContext context) {
    // Try to find a theme tweak scope (requires carbon_core package)
    // Using dynamic type to avoid hard dependency on carbon_core
    final tweakScope = context.dependOnInheritedWidgetOfExactType<InheritedWidget>();

    // Check if it's actually an CarbonThemeTweakScope (duck typing)
    if (tweakScope != null && tweakScope.runtimeType.toString() == 'CarbonThemeTweakScope') {
      try {
        // Access effectiveThemeMode via reflection-like approach
        final effectiveMode = (tweakScope as dynamic).effectiveThemeMode as ThemeMode;
        return effectiveMode == ThemeMode.dark;
      } catch (_) {
        // Fallback if reflection fails
      }
    }

    // No tweak found, use base theme mode
    final themeMode = modeOf(context) ?? ThemeMode.system;
    if (themeMode == ThemeMode.system) {
      return MediaQuery.platformBrightnessOf(context) == Brightness.dark;
    }
    return themeMode == ThemeMode.dark;
  }

  @override
  bool updateShouldNotify(covariant InheritedModel<CarbonThemeAspect> oldWidget) {
    return oldWidget is CarbonTheme && (oldWidget.themeMode != themeMode || oldWidget.themeContract != themeContract || oldWidget.onColoredSurface != onColoredSurface);
  }

  @override
  bool updateShouldNotifyDependent(
    InheritedModel<CarbonThemeAspect> oldWidget,
    Set<CarbonThemeAspect> dependencies,
  ) {
    if (oldWidget is CarbonTheme) {
      if (themeMode != oldWidget.themeMode && dependencies.contains(CarbonThemeAspect.themeMode)) {
        return true;
      }
      if (onColoredSurface != oldWidget.onColoredSurface && dependencies.contains(CarbonThemeAspect.onColoredSurface)) {
        return true;
      }
    }
    return false;
  }
}
