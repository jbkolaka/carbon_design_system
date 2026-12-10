//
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

/// {@category Skeleton}
library;

import 'package:flutter/widgets.dart';
import 'package:carbon_core/l10n/gen/carbon_localizations.dart';

/// Controls the skeleton state of supported Carbon components in a subtree.
///
/// The nearest provider determines the shared state. An individual component
/// with `skeleton: true` remains in its skeleton state even when the provider
/// is disabled. Because `skeleton` defaults to `false`, setting it to `false`
/// does not override an enabled provider. A nested disabled provider can
/// exclude a subtree.
///
/// ```dart
/// import 'package:carbon_core/components/skeleton/carbon_skeleton_provider.dart';
///
/// CarbonSkeletonProvider(
///   enabled: isLoading,
///   semanticsLabel: localizedLoadingMessage,
///   child: Column(
///     children: [
///       CarbonButton(
///         label: 'Continue',
///         appearance: CarbonButtonAppearance.defaultAppearance,
///         onPressed: () {},
///       ),
///       CarbonTag.text(label: 'Status'),
///     ],
///   ),
/// )
/// ```
///
/// An enabled provider exposes one loading live region and suppresses the
/// individual announcements of skeletons in its scope. Other descendants
/// remain accessible. Supply a localized [semanticsLabel]; no default label
/// is provided. Consecutive enabled providers share the outer announcement;
/// a disabled provider starts an independent scope.
class CarbonSkeletonProvider extends StatelessWidget {
  /// Whether supported descendant components display their skeletons.
  final bool enabled;

  /// Optional localized loading announcement for this group.
  ///
  /// For the Carbon loading message, use [CarbonLocalizations]:
  /// `CarbonLocalizations.of(context)?.core_common_loading_a11y`. If omitted,
  /// the provider has no loading label.
  final String? semanticsLabel;

  /// Descendants controlled by this provider.
  final Widget child;

  /// Creates a scope for a shared skeleton state.
  ///
  /// ```dart
  /// CarbonSkeletonProvider(
  ///   enabled: isLoading,
  ///   semanticsLabel: localizedLoadingMessage,
  ///   child: content,
  /// )
  /// ```
  const CarbonSkeletonProvider({
    super.key,
    required this.enabled,
    this.semanticsLabel,
    required this.child,
  });

  /// Returns the nearest shared skeleton state, or `false` without a provider.
  static bool isEnabledOf(BuildContext context) {
    return context
            .dependOnInheritedWidgetOfExactType<_SkeletonScope>()
            ?.enabled ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    final announce = enabled && !isEnabledOf(context);
    return _SkeletonScope(
      enabled: enabled,
      child: Semantics(
        container: announce,
        explicitChildNodes: announce,
        liveRegion: announce,
        label: announce ? semanticsLabel : null,
        child: child,
      ),
    );
  }
}

class _SkeletonScope extends InheritedWidget {
  const _SkeletonScope({required this.enabled, required super.child});

  final bool enabled;

  @override
  bool updateShouldNotify(_SkeletonScope oldWidget) =>
      enabled != oldWidget.enabled;
}
