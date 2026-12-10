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

/// {@category Badge}
library;

import 'package:material_ui/material_ui.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:carbon_core/components/badge/internal/carbon_badge_size_modifier.dart';
import 'package:carbon_core/components/badge/internal/carbon_badge_status_modifier.dart';
import 'package:carbon_core/components/common/carbon_icon_status.dart';
import 'package:carbon_core/components/utilities/app_assets.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// @nodoc
/// this is an internal enum should not be exposed to the user
enum _CarbonBadgeType { icon, count, standard }

/// The [CarbonBadgeSize] enum defines the size of the badge within the UI.
enum CarbonBadgeSize { xsmall, small, medium, large }

/// [Carbon Badge design guidelines](https://r.orange.fr/r/S-carbon-doc-badge)
///
/// **Reference design version : 1.2.0**
///
/// Badge is a UI element that emphasizes system notifications, status, or the categorization of an information,
/// throughout colour only. Badge is rendered as a coloured shape, without icon, text or number; and its chosen
/// size remains unchanged regardless of the changes of the interface size.
///
/// Badges have five statuses depending on the context of the information they represent.
/// Each status is designed to convey a specific meaning and ensure clarity in communication.
///
/// **A11Y recommendation:** Provide a `semanticsLabel` semantics to clarify the meaning of this badge.
///
/// This widget provides three distinct types of badges, each created using a
/// specific named constructor:
///
/// *   `CarbonBadge.standard`: A simple dot, useful for indicating a status or
///     the presence of new, unquantified items.
/// *   `CarbonBadge.count`: Displays a numerical value or short text. The text is
///     only visible for `medium` and `large` sizes. For numerical labels of 100
///     or more, it displays "+99".
/// *   `CarbonBadge.icon`: Displays an icon within the badge. The icon is only
///     visible for `medium` and `large` sizes.
///
/// ## Status model
///
/// - [Neutral] (optional custom icon)
/// - [Accent] (optional custom icon)
/// - [Positive] (fixed functional icon)
/// - [Info] (fixed functional icon)
/// - [Warning] (fixed functional icon)
/// - [Negative] (fixed functional icon)
///
/// This unifies:
/// - background color
/// - icon choice
/// - icon/text foreground color
///
/// ---
/// ## Behavior notes
///
/// - `count` text is visible only for [CarbonBadgeSize.medium] and [CarbonBadgeSize.large].
/// - Numeric values `>= 100` are formatted as `+99`.
/// - `icon` is visible only for [CarbonBadgeSize.medium] and [CarbonBadgeSize.large].
/// - For accessibility, always provide [semanticsLabel].
///
/// ---
///
/// ## Parameters :
/// - [status] : The badge's status, influencing its color and style (e.g., negative, positive, warning). **Used by `CarbonBadge.standard` and `CarbonBadge.count`**.
/// - [size] : The size of the badge, such as medium, large, etc., to fit various visual needs.
/// - [label] : An optional text to display inside the badge, often used for numbers or status texts. **Used by `CarbonBadge.count`**
/// - [status] :  The status of the badge. The background color of the badge and the icon color are based on this status. **Used by `CarbonBadge.icon`**
///   There are two types of status:
///   - Non-functional statuses: [Neutral] or [Accent]
///   Using a non-functional status, you can provide a custom icon related to the badge’s context.
///   - Functional statuses: [Positive], [Warning], [Negative], [Info].
///   Each functional status has its dedicated functional icon that matches the meaning of the badge.
///
/// - [child] : A custom widget to insert inside the badge for advanced customization.
/// - [semanticsLabel]: An optional accessibility label read by screen
///   readers, providing a clear description of the badge's meaning
///   (e.g., "5 new notifications", "Error", "Success").
///
/// Styling details :
/// - The size and margins are adjusted according to the badge [size] via [CarbonBadgeSize].
///
/// The badge's appearance can be customized using parameters for status, size,
/// and content.
///
/// ## Usage examples:
///
/// ### Standard badge
/// ```dart
/// CarbonBadge.standard(
///   status: Negative(),
///   size: CarbonBadgeSize.medium,
///   semanticsLabel: 'Erreur',
///   child: const Icon(Icons.mail),
/// )
/// ```
///
/// ### Count badge
/// ```dart
/// CarbonBadge.count(
///   label: '12',
///   status: Info(),
///   size: CarbonBadgeSize.large,
///   semanticsLabel: '12 notifications',
///   child: const Icon(Icons.notifications),
/// )
/// ```
///
/// ### Icon badge with functional status icon
/// ```dart
/// CarbonBadge.icon(
///   status: Warning(),
///   size: CarbonBadgeSize.large,
///   semanticsLabel: 'Avertissement',
///   child: const Icon(Icons.settings),
/// )
/// ```
///
/// ### Icon badge with custom icon (Neutral/Accent)
/// ```dart
/// CarbonBadge.icon(
///   status: Accent(icon: 'assets/heart-recommend.svg', tinted: false),
///   size: CarbonBadgeSize.large,
///   semanticsLabel: 'Favorite',
///   child: const Icon(Icons.person),
/// )
/// ```

class CarbonBadge extends StatefulWidget {
  final CarbonIconStatus status;
  final CarbonBadgeSize? size;
  final String? label;
  final Widget? child;
  final bool enabled;
  final String? semanticsLabel;
  final bool? _withIcon;

  const CarbonBadge.icon({
    super.key,
    this.size = CarbonBadgeSize.medium,
    this.child,
    this.enabled = true,
    this.semanticsLabel,
    this.status = const Negative(),
    bool withIcon = true,
  }) : label = null,
       _withIcon = withIcon;

  const CarbonBadge.standard({
    super.key,
    this.size = CarbonBadgeSize.medium,
    this.child,
    this.enabled = true,
    this.semanticsLabel,
    this.status = const Negative(),
  }) : label = null,
       _withIcon = false;

  const CarbonBadge.count({
    super.key,
    this.label,
    this.size = CarbonBadgeSize.medium,
    this.child,
    this.enabled = true,
    this.semanticsLabel,
    this.status = const Negative(),
  }) : _withIcon = false;

  @override
  State<CarbonBadge> createState() => _CarbonBadgeState();
}

class _CarbonBadgeState extends State<CarbonBadge> {
  @override
  Widget build(BuildContext context) {
    Widget? badgeLabel;
    final badgeStatusModifier = CarbonBadgeStatusModifier(context);
    final badgeSizeModifier = CarbonBadgeSizeModifier(context);
    final badge = CarbonTheme.of(context).componentsTokens(context).badge;
    // Check for the icon property
    final hasIcon = switch (widget.status) {
      // If it's a Neutral or Accent type, check if its icon property is not null
      Neutral(icon: final assets) => assets != null,
      Accent(icon: final assets) => assets != null,
      // For all other statuses (Positive, Info, etc.), the icon is fixed, so we consider it present.
      Positive() || Info() || Warning() || Negative() => true,
    };

    switch (type) {
      case _CarbonBadgeType.standard:
        badgeLabel = const SizedBox.shrink();
        break;
      case _CarbonBadgeType.icon:
        badgeLabel = _buildBadgeWithIcon(context);
        break;
      case _CarbonBadgeType.count:
        badgeLabel = _buildBadgeWithNumber(context);
        break;
    }
    final textScaler = MediaQuery.of(context).textScaler;
    final scaledSize = textScaler.scale(badgeSizeModifier.getSize(widget.size));

    return Container(
      width: type == _CarbonBadgeType.count || type == _CarbonBadgeType.standard
          ? null
          : scaledSize,
      height:
          type == _CarbonBadgeType.count || type == _CarbonBadgeType.standard
          ? null
          : scaledSize,
      constraints: BoxConstraints(
        minHeight: scaledSize,
        minWidth: scaledSize,
        maxHeight:
            type == _CarbonBadgeType.count || type == _CarbonBadgeType.standard
            ? double.infinity
            : scaledSize,
        maxWidth:
            type == _CarbonBadgeType.count || type == _CarbonBadgeType.standard
            ? double.infinity
            : scaledSize,
      ),
      child: Semantics(
        label: widget.semanticsLabel,
        enabled: widget.enabled,
        child: _CarbonBadgeType.standard == type
            ? Badge(
                smallSize: scaledSize,
                alignment: widget.size == CarbonBadgeSize.large
                    ? AlignmentDirectional(5, -1.5)
                    : widget.size == CarbonBadgeSize.medium
                    ? AlignmentDirectional(2, -1.3)
                    : null,

                backgroundColor: badgeStatusModifier.getStatusColor(
                  widget.status,
                  widget.enabled,
                  false,
                ),
                child: widget.child,
              )
            : Badge(
                padding: _CarbonBadgeType.icon == type && hasIcon
                    ? EdgeInsetsDirectional.all(
                        badgeSizeModifier.getBadgeIconOffsetsPadding(
                          widget.size,
                          widget.status,
                        ),
                      )
                    : widget.size == CarbonBadgeSize.large
                    ? EdgeInsetsDirectional.only(
                        start: badge.spacePaddingInlineLarge,
                        end: badge.spacePaddingInlineLarge,
                      )
                    : EdgeInsetsDirectional.only(
                        start: badge.spacePaddingInlineMedium,
                        end: badge.spacePaddingInlineMedium,
                      ),
                backgroundColor: badgeStatusModifier.getStatusColor(
                  widget.status,
                  widget.enabled,
                  _CarbonBadgeType.icon == type,
                ),
                label: badgeLabel,
                child: widget.child,
              ),
      ),
    );
  }

  /// Helper to build badge text, only for medium/large sizes
  Widget _buildBadgeWithNumber(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final badgeStatusModifier = CarbonBadgeStatusModifier(context);
    // this condition is two eliminate the text when we are in XSmall or Small
    return widget.size == CarbonBadgeSize.large ||
            widget.size == CarbonBadgeSize.medium
        ? ExcludeSemantics(
            child: Text(
              _formattedLabel(),
              style: widget.size == CarbonBadgeSize.large
                  ? theme.typographyTokens
                        .typeLabelDefaultMedium(context)
                        .copyWith(
                          color: badgeStatusModifier.getTextColor(
                            widget.status,
                            widget.enabled,
                          ),
                        )
                  : theme.typographyTokens
                        .typeLabelDefaultSmall(context)
                        .copyWith(
                          color: badgeStatusModifier.getTextColor(
                            widget.status,
                            widget.enabled,
                          ),
                        ),
              textAlign: TextAlign.center,
            ),
          )
        : Container();
  }

  /// Static method to build icon from asset name
  Widget _buildBadgeWithIcon(BuildContext context) {
    final badgeStatusModifier = CarbonBadgeStatusModifier(context);

    // This gets the fixed icon for Positive, Negative, etc.
    final fixedIcon = badgeStatusModifier.getIcon(widget.status);

    // This correctly gets the user-defined icon for Neutral and Accent
    final userDefinedIcon = widget.status.nonFunctionalIcon;

    // The logic correctly prioritizes which icon to use.
    final iconPath = fixedIcon ?? userDefinedIcon ?? "";

    final isTinted = widget.status.isTinted;

    if (widget.status is Warning) {
      final iconTokens = CarbonTheme.of(context).componentsTokens(context).icon;

      return widget.enabled
          ? Stack(
              alignment: Alignment.center,
              children: [
                // Background shape
                SizedBox.expand(
                  child: SvgPicture.asset(
                    excludeFromSemantics: true,
                    fit: BoxFit.contain,
                    AppAssets.icons.badgeIconWarningExternalShape,
                    colorFilter: ColorFilter.mode(
                      iconTokens.colorContentStatusWarningExternalShape,
                      BlendMode.srcIn,
                    ),
                    package: CarbonTheme.of(context).packageName,
                  ),
                ),
                // Foreground shape
                SizedBox.expand(
                  child: SvgPicture.asset(
                    excludeFromSemantics: true,
                    fit: BoxFit.contain,
                    AppAssets.icons.badgeIconWarningInternalShape,
                    colorFilter: ColorFilter.mode(
                      iconTokens.colorContentStatusWarningInternalShape,
                      BlendMode.srcIn,
                    ),
                    package: CarbonTheme.of(context).packageName,
                  ),
                ),
              ],
            )
          : SizedBox.expand(
              child: SvgPicture.asset(
                excludeFromSemantics: true,
                AppAssets.icons.badgeIconWarningInternalShape,
                fit: BoxFit.contain,
                package: CarbonTheme.of(context).packageName,
                colorFilter: ColorFilter.mode(
                  CarbonTheme.of(context)
                      .colorScheme(context)
                      .contentOnActionDisabled,
                  BlendMode.srcIn,
                ),
              ),
            );
    }

    return Container(
      color: widget.status.getBackgroundColor ?? ColorRawTokens.transparent,
      child: SizedBox.expand(
        child: SvgPicture.asset(
          matchTextDirection: true,
          excludeFromSemantics: true,
          iconPath,
          fit: BoxFit.contain,
          package: fixedIcon != null
              ? CarbonTheme.of(context).packageName
              : null,
          colorFilter: userDefinedIcon != null && !isTinted
              ? null
              : ColorFilter.mode(
                  badgeStatusModifier.getIconColor(
                    widget.status,
                    widget.enabled,
                  ),
                  BlendMode.srcIn,
                ),
        ),
      ),
    );
  }

  /// Formats a numeric label, replacing values >= 100 with "+99"
  String _formattedLabel() {
    final label = widget.label;
    if (label == null || label.isEmpty) {
      return '';
    }

    try {
      final value = BigInt.parse(label);
      if (value >= BigInt.from(100)) {
        return '+99';
      }
    } catch (e) {
      return label;
    }
    return label;
  }

  /// Returns the [_CarbonBadgeType] of badge content to display based on the widget configuration.
  ///
  /// This getter determines what kind of badge should be shown:
  /// - [_CarbonBadgeType.icon]: when an icon is provided, regardless of size.
  /// - [_CarbonBadgeType.count]: when a label (e.g. a number) is provided **and**
  ///   the badge size is either `medium` or `large`.
  /// - [_CarbonBadgeType.standard]: when neither icon nor label applies (fallback case).
  _CarbonBadgeType get type {
    final isMediumOrLarge =
        widget.size == CarbonBadgeSize.medium ||
        widget.size == CarbonBadgeSize.large;

    // Check for the icon property
    final hasIcon = switch (widget.status) {
      // If it's a Neutral or Accent type, check if its icon property is not null
      Neutral(icon: final assets) => assets != null,
      Accent(icon: final assets) => assets != null,
      // For all other statuses (Positive, Info, etc.), the icon is fixed, so we consider it present.
      Positive() || Info() || Warning() || Negative() => true,
    };

    if (hasIcon && widget._withIcon == true) {
      return _CarbonBadgeType.icon;
    } else if (widget.label != null && isMediumOrLarge) {
      return _CarbonBadgeType.count;
    } else {
      return _CarbonBadgeType.standard;
    }
  }
}
