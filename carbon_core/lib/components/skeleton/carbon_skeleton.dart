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

import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/skeleton/carbon_skeleton_provider.dart';
import 'package:carbon_core/l10n/gen/carbon_localizations.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:carbon_theme_contract/carbon_theme.dart';

/// [Carbon Skeleton Design Guidelines](https://r.orange.fr/r/S-carbon-doc-skeleton)
///
/// **Reference design version : 1.0.0**
///
/// A skeleton is a UI element that indicates when content is loading. The skeleton enhances user experience by
/// temporarily replacing content with gray areas or animations that simulate the visual structure of the forthcoming
/// content.
///
/// [CarbonSkeleton] does not expose `width`/`height` parameters of its own and relies on the size
/// constraints provided by its parent. To display it at a specific size, wrap it in a [SizedBox]
/// (or any other size-constraining widget) instead of passing size values directly:
///
/// ```dart
/// SizedBox(
///   width: 250,
///   height: 80,
///   child: CarbonSkeleton(),
/// )
/// ```
///
/// ```dart
/// CarbonSkeleton(
///   animated: true,
///   hasSecurityMargin: false,
/// )
/// ```
///
/// To show skeletons on several supported Carbon components at once, wrap them
/// in an `CarbonSkeletonProvider`. Each component retains its own skeleton
/// layout and security margin.
///
/// ## Accessibility
///
/// ### Isolated skeleton
///
/// Outside an enabled [CarbonSkeletonProvider], each skeleton exposes a
/// `Semantics` live region with the localized loading message from
/// [CarbonLocalizations]. Register the Carbon localization delegate in the
/// application so this message is available. The skeleton's visual content
/// is excluded from semantics.
///
/// ```dart
/// SizedBox(
///   width: 200,
///   height: 40,
///   child: CarbonSkeleton(),
/// )
/// ```
///
/// ### Multiple skeletons
///
/// Wrap related skeletons or supported Carbon components in an enabled
/// [CarbonSkeletonProvider] to suppress their individual loading announcements.
/// Pass a localized `semanticsLabel` to expose one loading live region for
/// the group. The provider does not supply a default label when it is omitted.
///
/// ```dart
/// import 'package:carbon_core/components/skeleton/carbon_skeleton_provider.dart';
/// import 'package:carbon_core/l10n/gen/carbon_localizations.dart';
///
/// CarbonSkeletonProvider(
///   enabled: isLoading,
///   semanticsLabel: CarbonLocalizations.of(context)?.core_common_loading_a11y,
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
/// Other descendants remain accessible. When loading ends, components return
/// to their normal semantics. Consecutive enabled providers share the outer
/// provider's announcement; a disabled nested provider starts an independent
/// scope, where individually enabled skeletons retain their own live regions.
/// A custom label should be localized by the application.
///
/// A live region requests an announcement, but its timing and delivery depend
/// on the screen reader. Check the loading transition with TalkBack and
/// VoiceOver. The shimmer is automatically disabled when the system requests
/// reduced motion.
///
class CarbonSkeleton extends StatefulWidget {
  /// Whether the shimmer sweep animation is enabled. Defaults to `true`. Automatically disabled
  /// when the system "reduce motion" accessibility setting is active, regardless of this value.
  final bool animated;

  /// Whether to apply vertical padding to the skeleton. Defaults to true.
  final bool hasSecurityMargin;

  /// Creates an [CarbonSkeleton].
  const CarbonSkeleton({
    super.key,
    this.animated = true,
    this.hasSecurityMargin = true,
  });

  @override
  State<CarbonSkeleton> createState() => _CarbonSkeletonState();
}

class _CarbonSkeletonState extends State<CarbonSkeleton>
    with SingleTickerProviderStateMixin {
  // The shimmer sweeps across the skeleton in 800ms, then holds at the end position for 450ms
  // before the next sweep starts, giving the animation a brief pause between each pass.
  static const _shimmerMoveDuration =
      motion.durationSlow02; // closest raw token (700ms)
  static final _shimmerPauseDuration = motion.durationSlow01;
  static final _shimmerTotalDuration =
      _shimmerMoveDuration + _shimmerPauseDuration;
  static final _shimmerMoveFraction =
      _shimmerMoveDuration.inMilliseconds /
      _shimmerTotalDuration.inMilliseconds;

  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: _shimmerTotalDuration,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Returns `true` when the OS accessibility settings request that animations be suppressed.
  ///
  /// Combines [MediaQuery.disableAnimationsOf] — Android's global "Remove animations" toggle and
  /// any host app override — with iOS's "Reduce Motion" flag, read directly from the platform
  /// dispatcher since [MediaQuery.disableAnimationsOf] does not reliably reflect it on iOS.
  bool _shouldDisableAnimations(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return true;
    }
    final accessibilityFeatures = View.of(context)
        .platformDispatcher
        .accessibilityFeatures;
    return accessibilityFeatures.reduceMotion;
  }

  @override
  Widget build(BuildContext context) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).skeleton;
    final padding = CarbonTheme.of(context)
        .spaceScheme(context)
        .paddingBlockThreeExtraSmall;
    final shouldAnimate = widget.animated && !_shouldDisableAnimations(context);

    // The shimmer is a dedicated gradient layer drawn on top of the background and translated
    // from fully off-screen left to fully off-screen right, clipped to the skeleton's bounds.
    // Using a separate layer with normal alpha blending (instead of a ShaderMask blend mode)
    // keeps the sweep clearly visible regardless of how subtle the gradient token colors are.
    final shimmer = LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth;
        return AnimatedBuilder(
          animation: _controller,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  tokens.colorGradientStartEnd,
                  tokens.colorGradientMiddle,
                  tokens.colorGradientStartEnd,
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),
          builder: (context, child) {
            // Ease the sweep across the move fraction of the cycle, then hold it in place
            // (Interval clamps to the curve's end value) for the remaining pause fraction.
            final progress = Interval(
              0.0,
              _shimmerMoveFraction,
              curve: motion.motion(
                motion.EasingName.standard,
                motion.EasingMode.productive,
              ),
            ).transform(_controller.value);
            final dx = -maxWidth + progress * 2 * maxWidth;
            return Transform.translate(offset: Offset(dx, 0), child: child);
          },
        );
      },
    );

    final content = SizedBox(
      width: 200,
      height: 62,
      child: Padding(
        padding: widget.hasSecurityMargin
            ? EdgeInsets.symmetric(vertical: padding)
            : EdgeInsets.zero,
        child: ClipRect(
          child: Stack(
            fit: StackFit.expand,
            children: [
              ColoredBox(color: tokens.colorBg),
              if (shouldAnimate) shimmer,
            ],
          ),
        ),
      ),
    );

    if (CarbonSkeletonProvider.isEnabledOf(context)) {
      return ExcludeSemantics(child: content);
    }

    return Semantics(
      liveRegion: true,
      label: CarbonLocalizations.of(context)?.core_common_loading_a11y,
      child: ExcludeSemantics(child: content),
    );
  }
}
