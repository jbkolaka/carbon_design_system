/*
 * // Software Name: Carbon Design System Flutter
 * // SPDX-FileCopyrightText: Copyright (c) IBM Corp.
 * // SPDX-License-Identifier: Apache-2.0
 *
 * // This software is distributed under the Apache-2.0 license,
 * // the text of which is available at https://www.apache.org/licenses/LICENSE-2.0
 * // or see the "LICENSE" file for more details.
 *
 * // Software description: Flutter library of reusable graphical components
 *
 */

/// @nodoc
library;

import 'package:material_ui/material_ui.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

// ---------------------------------------------------------------------------
// Asset & icon sizes
// ---------------------------------------------------------------------------

/// Represents the size of an asset (icon or image) inside an [CarbonListItem].
enum CarbonListItemAssetSize {
  /// Small asset — maps to [CarbonListItemTokens.sizeAssetSmall].
  small,

  /// Medium asset — maps to [CarbonListItemTokens.sizeAssetMedium].
  medium,

  /// Large asset — maps to [CarbonListItemTokens.sizeAssetLarge].
  large,

  /// Extra-large asset — maps to [CarbonListItemTokens.sizeAssetXlarge].
  extraLarge;

  /// Resolves the pixel size from the active theme tokens.
  double value(BuildContext context) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .controlListItem;
    return switch (this) {
      CarbonListItemAssetSize.small => tokens.sizeAssetSmall,
      CarbonListItemAssetSize.medium => tokens.sizeAssetMedium,
      CarbonListItemAssetSize.large => tokens.sizeAssetLarge,
      CarbonListItemAssetSize.extraLarge => tokens.sizeAssetXlarge,
    };
  }
}

/// Represents the size of an icon slot inside a default-size [CarbonListItem]
/// or [CarbonCardItem].
///
/// Use an icon to reinforce the meaning of the item or help users identify
/// a familiar category, object or status.
///
/// ⚠️ Only [medium] and [large] are available at default size — reusing the
/// existing [CarbonListItemAssetSize.medium] / [CarbonListItemAssetSize.large]
/// tokens (no dedicated icon-size token). The compact variants
/// (`CarbonSmallListItem` / `CarbonSmallCardItem`) do not expose this enum: their
/// icons are always rendered at the single [CarbonListItemAssetSize.small] size.
enum CarbonListItemIconSize {
  /// Medium icon — maps to [CarbonListItemAssetSize.medium].
  ///
  /// Use for standard and compact list items. This is the preferred size when
  /// the icon provides secondary visual support.
  medium,

  /// Large icon — maps to [CarbonListItemAssetSize.large].
  ///
  /// Use when the icon needs stronger prominence or when the item has a larger
  /// height, multiline content or additional supporting information.
  large;

  /// Converts to the corresponding [CarbonListItemAssetSize].
  CarbonListItemAssetSize get assetSize => switch (this) {
    CarbonListItemIconSize.medium => CarbonListItemAssetSize.medium,
    CarbonListItemIconSize.large => CarbonListItemAssetSize.large,
  };
}

/// Represents the size of an image slot inside an [CarbonListItem].
///
/// Controls the dimensions and visual prominence of the image.
///
/// ⚠️ **Important**: Use the same image size for equivalent items within the
/// same list. Do not mix sizes arbitrarily. Different sizes may suggest a
/// hierarchy or importance that does not exist.
enum CarbonListItemImageSize {
  /// Medium image — maps to [CarbonListItemAssetSize.medium].
  ///
  /// Use in compact or information-dense lists where the image remains
  /// secondary to the text.
  medium,

  /// Large image — maps to [CarbonListItemAssetSize.large].
  ///
  /// Use in standard content lists where visual identification is important.
  large,

  /// Extra-large image — maps to [CarbonListItemAssetSize.extraLarge].
  ///
  /// Use when the image is a significant part of the content, such as a
  /// product or media preview.
  extraLarge;

  /// Converts to the corresponding [CarbonListItemAssetSize].
  CarbonListItemAssetSize get assetSize => switch (this) {
    CarbonListItemImageSize.medium => CarbonListItemAssetSize.medium,
    CarbonListItemImageSize.large => CarbonListItemAssetSize.large,
    CarbonListItemImageSize.extraLarge => CarbonListItemAssetSize.extraLarge,
  };
}

/// Represents the aspect-ratio format of an image inside an [CarbonListItem].
///
/// Defines the aspect ratio of the image container.
///
/// ⚠️ **Important**: Do not crop meaningful content in a way that makes the
/// image difficult to understand. Use an appropriate focal point when the
/// source image is cropped automatically.
enum CarbonListItemImageFormat {
  /// Square image (1:1 ratio).
  ///
  /// Use for square visual content such as products, logos, album covers or
  /// profile-related imagery.
  square,

  /// Widescreen image (16:9 ratio).
  ///
  /// Use for landscape content such as editorial images or wide media thumbnails.
  widescreen;

  /// Returns the width-to-height ratio for this format.
  double get ratio => switch (this) {
    CarbonListItemImageFormat.square => 1.0,
    CarbonListItemImageFormat.widescreen => 16.0 / 9.0,
  };
}

// ---------------------------------------------------------------------------
// Text style
// ---------------------------------------------------------------------------

/// Represents the text style of a text slot inside an [CarbonListItem].
enum CarbonListItemTextStyle {
  /// Default label style.
  label,

  /// Muted label style (secondary text color).
  labelMuted,

  /// Strong label style (bold).
  labelStrong,
}

// ---------------------------------------------------------------------------
// Indicator (navigation chevron / icon)
// ---------------------------------------------------------------------------

/// Represents the navigation indicator of an [CarbonListItem].
///
/// An indicator is only rendered when the list item has an [CarbonListItem.onTap]
/// callback (navigation variant). Use [CarbonListItemDefaults.indicator] as the
/// default value.
sealed class CarbonListItemIndicator {
  /// Creates a navigation-indicator configuration.
  const CarbonListItemIndicator();
}

/// Forward navigation indicator — chevron displayed at the **end** of the row.
///
/// Default indicator for navigation list items.
class CarbonListItemIndicatorNext extends CarbonListItemIndicator {
  /// Creates a forward navigation indicator.
  const CarbonListItemIndicatorNext();
}

/// Backward navigation indicator — chevron displayed at the **start** of the row.
class CarbonListItemIndicatorPrevious extends CarbonListItemIndicator {
  /// Creates a backward navigation indicator.
  const CarbonListItemIndicatorPrevious();
}

/// External navigation indicator — icon displayed at the **end** of the row,
/// typically used for links that open outside the current context.
class CarbonListItemIndicatorExternal extends CarbonListItemIndicator {
  /// Creates an external navigation indicator.
  const CarbonListItemIndicatorExternal();
}

// ---------------------------------------------------------------------------
// Decoration
// ---------------------------------------------------------------------------

/// Represents the visual decoration applied to an [CarbonListItem].
///
/// Each subclass controls whether a divider is shown and whether a background
/// or outline is applied.
sealed class CarbonListItemDecoration {
  /// Whether a bottom divider is displayed.
  final bool divider;

  /// Creates a list-item decoration configuration.
  const CarbonListItemDecoration({required this.divider});
}

/// No decoration — optionally shows a bottom divider.
///
/// This is the default decoration for [CarbonListItem].
final class CarbonListItemDecorationNone extends CarbonListItemDecoration {
  /// Creates a decoration without background or outline.
  const CarbonListItemDecorationNone({super.divider = true});
}

/// Persistent background highlight — optionally shows a bottom divider.
///
/// The background color is drawn in all states (enabled, disabled, hovered, …).
final class CarbonListItemDecorationBackground
    extends CarbonListItemDecoration {
  /// Creates a decoration with a persistent background.
  const CarbonListItemDecorationBackground({super.divider = true});
}

/// Background shown only on interaction (hover / press / focus) — optionally
/// shows a bottom divider. No background is drawn when enabled or disabled.
final class CarbonListItemDecorationBackgroundOnInteraction
    extends CarbonListItemDecoration {
  /// Creates a decoration that only shows a background on interaction.
  const CarbonListItemDecorationBackgroundOnInteraction({super.divider = true});
}

/// Persistent outlined border — no divider. An interaction background fill is
/// also drawn on hover, press and focus.
final class CarbonListItemDecorationOutlined extends CarbonListItemDecoration {
  /// Creates a decoration with a persistent outline.
  const CarbonListItemDecorationOutlined() : super(divider: false);
}

/// Outlined border shown on hover and press (keyboard focus draws the standard
/// focus ring instead) — no divider. An interaction background fill is also
/// drawn on hover, press and focus.
final class CarbonListItemDecorationOutlinedOnInteraction
    extends CarbonListItemDecoration {
  /// Creates a decoration that only shows an outline on interaction.
  const CarbonListItemDecorationOutlinedOnInteraction() : super(divider: false);
}
