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

/// {@category List item}
library;

import 'package:material_ui/material_ui.dart';
// TODO[v1.0]: Uncomment when avatar support is implemented.
// import 'package:carbon_core/components/avatar/carbon_avatar.dart';
import 'package:carbon_core/components/common/carbon_icon_status.dart';
// TODO[v1.0]: Uncomment when flag support is implemented.
// import 'package:carbon_core/components/flag/carbon_flag.dart';
import 'package:carbon_core/components/list_item/internal/carbon_list_item_state.dart';
import 'package:carbon_core/components/list_item/internal/carbon_list_item_types.dart';

/// Base sealed class for the trailing slot of an [CarbonListItem].
///
/// Each subclass is a **data class** — it holds configuration only.
/// Rendering is handled by `_buildTrailing` inside [CarbonListItem].
sealed class CarbonListItemTrailing {
  /// Creates a trailing-slot configuration.
  const CarbonListItemTrailing();
}

// ---------------------------------------------------------------------------
// Text
// ---------------------------------------------------------------------------

/// Discriminates between the text style variants for [CarbonListItemTrailingText].
sealed class CarbonListItemTrailingTextType {
  /// Creates a trailing text-style configuration.
  const CarbonListItemTrailingTextType();
}

/// Default label style on the trailing side.
///
/// Use for standard secondary information that should remain clearly readable
/// without drawing more attention than the primary label.
class CarbonListItemTrailingLabel extends CarbonListItemTrailingTextType {
  /// The trailing text to render.
  final String text;

  /// Creates a default trailing-label configuration.
  const CarbonListItemTrailingLabel(this.text);
}

/// Muted (secondary) label style on the trailing side.
///
/// Use for low-priority metadata that supports the item but is not essential
/// to its immediate understanding.
class CarbonListItemTrailingLabelMuted extends CarbonListItemTrailingTextType {
  /// The trailing text to render.
  final String text;

  /// Creates a muted trailing-label configuration.
  const CarbonListItemTrailingLabelMuted(this.text);
}

/// Bold (strong) label style on the trailing side.
///
/// Use when the trailing value requires additional visual emphasis, for
/// example when users need to compare important values across a navigation
/// list.
class CarbonListItemTrailingLabelStrong extends CarbonListItemTrailingTextType {
  /// The trailing text to render.
  final String text;

  /// Creates a strong trailing-label configuration.
  const CarbonListItemTrailingLabelStrong(this.text);
}

/// Stacked label + extra-label on the trailing side.
class CarbonListItemTrailingLabelAndExtraLabel
    extends CarbonListItemTrailingTextType {
  /// The primary trailing text to render.
  final String text;

  /// The secondary strong text displayed with [text].
  final String extraLabel;

  /// Creates a stacked trailing-text configuration.
  const CarbonListItemTrailingLabelAndExtraLabel(this.text, this.extraLabel);
}

/// Trailing text slot — renders a single or stacked text using [textType].
///
/// Example:
/// ```dart
/// CarbonListItemTrailingText(CarbonListItemTrailingLabel('99€'))
/// CarbonListItemTrailingText(CarbonListItemTrailingLabelAndExtraLabel('99€', 'TTC'))
/// ```
class CarbonListItemTrailingText extends CarbonListItemTrailing {
  /// The trailing text variant to render.
  final CarbonListItemTrailingTextType textType;

  /// Creates a trailing text configuration.
  const CarbonListItemTrailingText(this.textType);
}

// ---------------------------------------------------------------------------
// Badge & tag
// ---------------------------------------------------------------------------

/// Trailing badge slot.
///
/// Accepts a `Widget Function(bool enable)` builder so the list item can
/// forward its own `enable` state into the badge's `enabled` parameter.
///
/// Example:
/// ```dart
/// CarbonListItemTrailingBadge(
///   (enable) => CarbonBadge.standard(status: Info(), semanticsLabel: 'badge', enabled: enable),
/// )
/// ```
class CarbonListItemTrailingBadge extends CarbonListItemTrailing {
  /// Builder used to render the badge with the current enabled state.
  final Widget Function(bool enable) badge;

  /// Creates a trailing badge configuration.
  const CarbonListItemTrailingBadge(this.badge);
}

/// Trailing tag slot.
///
/// Accepts a `Widget Function(bool enable)` builder so the list item can
/// forward its own `enable` state into the tag's `enabled` parameter.
///
/// Example:
/// ```dart
/// CarbonListItemTrailingTag(
///   (enable) => CarbonTag.text(label: 'Label', status: Positive(), enabled: enable),
/// )
/// ```
class CarbonListItemTrailingTag extends CarbonListItemTrailing {
  /// Builder used to render the tag with the current enabled state.
  final Widget Function(bool enable) tag;

  /// Creates a trailing tag configuration.
  const CarbonListItemTrailingTag(this.tag);
}

// ---------------------------------------------------------------------------
// Icon
// ---------------------------------------------------------------------------

/// Trailing icon slot.
///
/// Use an icon to reinforce the meaning of the item or help users identify
/// a familiar category, object or status.
///
/// Example:
/// ```dart
/// CarbonListItemTrailingIcon(Positive())
/// CarbonListItemTrailingIcon(Neutral(icon: 'assets/star.svg'), size: CarbonListItemIconSize.large)
/// ```
class CarbonListItemTrailingIcon extends CarbonListItemTrailing {
  /// The icon status that drives both the asset and its color.
  ///
  /// Functional statuses ([Positive], [Info], [Warning], [Negative]) use fixed
  /// icons. The contextual status ([Neutral]) accepts a custom icon asset
  /// path. [Accent] is not supported in list item icon slots.
  final CarbonIconStatus iconStatus;

  /// Size of the icon. Defaults to [CarbonListItemIconSize.medium].
  ///
  /// - [CarbonListItemIconSize.medium]: Preferred for standard and compact items
  ///   when the icon provides secondary visual support.
  /// - [CarbonListItemIconSize.large]: Use when the icon needs stronger prominence
  ///   or when the item has multiline content or additional information.
  final CarbonListItemIconSize size;

  /// Creates a trailing icon configuration.
  ///
  /// Throws an [AssertionError] if [iconStatus] is [Accent].
  const CarbonListItemTrailingIcon(
    this.iconStatus, {
    this.size = CarbonListItemIconSize.medium,
  }) : assert(
         iconStatus is! Accent,
         'Accent is not supported in list item icon slots. '
         'Use Neutral with a custom icon instead.',
       );
}

// ---------------------------------------------------------------------------
// Image & flag
// ---------------------------------------------------------------------------

/// Trailing image slot.
///
/// The image comes either from a local [asset] or from an asynchronous
/// source ([NetworkImage], [MemoryImage] or any custom [ImageProvider])
/// via the `provider` named constructor — the Flutter counterpart of passing
/// an async `Painter` on Android.
///
/// Example:
/// ```dart
/// CarbonListItemTrailingImage(
///   asset: 'assets/images/photo.jpg',
///   semanticsLabel: 'Product photo',
///   size: CarbonListItemImageSize.large,
///   format: CarbonListItemImageFormat.widescreen,
///   rounded: true,
/// )
/// // Asynchronous image from the network, with a placeholder shown while
/// // loading (and if loading fails)
/// CarbonListItemTrailingImage.provider(
///   provider: NetworkImage('https://example.com/photo.jpg'),
///   semanticsLabel: 'Product photo',
///   placeholder: Image.asset('assets/placeholder.jpg'),
/// )
/// // Or from any other ImageProvider (memory, file, app-provided caching
/// // library), with a custom placeholder
/// CarbonListItemTrailingImage.provider(
///   provider: MemoryImage(bytes),
///   placeholder: ColoredBox(color: CarbonTheme.of(context).colorTokens.layer),
/// )
/// ```
class CarbonListItemTrailingImage extends CarbonListItemTrailing {
  /// Path to the image asset (raster or SVG).
  ///
  /// Mutually exclusive with [provider] — set by the default constructor.
  final String? asset;

  /// Image provider for an image loaded asynchronously or from a non-asset
  /// source ([NetworkImage], [MemoryImage] or any custom provider).
  ///
  /// Mutually exclusive with [asset] — set by the `provider` named constructor.
  final ImageProvider? provider;

  /// Widget displayed in place of the image while [provider] is loading and
  /// if loading fails. Ignored for asset images.
  ///
  /// When `null`, the image background color is shown as a plain placeholder.
  final Widget? placeholder;

  /// Accessibility description of the image for screen readers.
  ///
  /// When `null`, the image is excluded from the accessibility tree.
  final String? semanticsLabel;

  /// Size of the image. Defaults to [CarbonListItemImageSize.medium].
  ///
  /// - [CarbonListItemImageSize.medium]: Use in compact or information-dense
  ///   lists where the image remains secondary to the text.
  /// - [CarbonListItemImageSize.large]: Use in standard content lists where
  ///   visual identification is important.
  /// - [CarbonListItemImageSize.extraLarge]: Use when the image is a significant
  ///   part of the content, such as a product or media preview.
  final CarbonListItemImageSize size;

  /// Aspect-ratio format. Defaults to [CarbonListItemImageFormat.square].
  ///
  /// - [CarbonListItemImageFormat.square] (1:1): Use for square visual content
  ///   such as products, logos, album covers or profile-related imagery.
  /// - [CarbonListItemImageFormat.widescreen] (16:9): Use for landscape content
  ///   such as editorial images or wide media thumbnails.
  final CarbonListItemImageFormat format;

  /// Whether the image is displayed with rounded corners. Defaults to `false`.
  ///
  /// The corner style should reflect the type of content and remain consistent
  /// with the visual language used elsewhere in the product.
  ///
  /// - `false`: Displays the image with square corners.
  /// - `true`: Displays the image with rounded corners.
  final bool rounded;

  /// Creates a trailing image configuration from a local asset.
  const CarbonListItemTrailingImage({
    required String this.asset,
    this.semanticsLabel,
    this.size = CarbonListItemImageSize.medium,
    this.format = CarbonListItemImageFormat.square,
    this.rounded = false,
  }) : provider = null,
       placeholder = null;

  /// Creates a trailing image configuration from any [ImageProvider]
  /// ([NetworkImage], [MemoryImage] or a provider supplied by the app).
  ///
  /// [placeholder] is shown while the image is loading and if loading fails;
  /// when `null`, the image background color shows through instead.
  ///
  /// ```dart
  /// CarbonListItemTrailingImage.provider(
  ///   provider: NetworkImage('https://example.com/photo.jpg'),
  ///   semanticsLabel: 'Product photo',
  ///   placeholder: Image.asset('assets/placeholder.jpg'),
  /// )
  /// ```
  const CarbonListItemTrailingImage.provider({
    required this.provider,
    this.semanticsLabel,
    this.size = CarbonListItemImageSize.medium,
    this.format = CarbonListItemImageFormat.square,
    this.rounded = false,
    this.placeholder,
  }) : asset = null;
}

// TODO[v1.0]: Uncomment when flag support is implemented.
// /// Trailing flag slot — renders an [CarbonFlag] on the trailing side of the row.
// ///
// /// Pass an [CarbonFlag] with the desired country code. The flag is resized to
// /// match the list item token dimensions, whatever its intrinsic size.
// ///
// /// Example:
// /// ```dart
// /// CarbonListItemTrailingFlag(CarbonFlag('fr'))
// /// CarbonListItemTrailingFlag(CarbonFlag('gb'))
// /// ```
// class CarbonListItemTrailingFlag extends CarbonListItemTrailing {
//   /// The flag widget to display.
//   final CarbonFlag flag;
//
//   /// Creates a trailing flag configuration.
//   const CarbonListItemTrailingFlag(this.flag);
// }

// ---------------------------------------------------------------------------
// Avatar
// ---------------------------------------------------------------------------

// TODO[v1.0]: Uncomment when avatar support is implemented.
// /// Trailing avatar slot.
// ///
// /// Example:
// /// ```dart
// /// CarbonListItemTrailingAvatar(CarbonAvatar(monogram: 'JD'))
// /// ```
// class CarbonListItemTrailingAvatar extends CarbonListItemTrailing {
//   /// The avatar widget to display.
//   final CarbonAvatar avatar;
//
//   /// Creates a trailing avatar configuration.
//   const CarbonListItemTrailingAvatar(this.avatar);
// }

// ---------------------------------------------------------------------------
// Custom
// ---------------------------------------------------------------------------

/// A custom trailing slot with a widget builder function.
///
/// Used internally by [CarbonSmallListItem] to adapt its own trailing types.
class CarbonListItemTrailingCustom extends CarbonListItemTrailing {
  /// Builder used to render the custom trailing content.
  final Widget Function(BuildContext context, {bool enable}) builder;

  /// Creates a custom trailing configuration.
  const CarbonListItemTrailingCustom(this.builder);
}

/// A fully custom trailing slot.
///
/// Use it for custom trailing content that cannot be represented by the other
/// available trailing types. It provides flexibility for specific product
/// requirements, but it should be used as an exception rather than the default
/// solution.
///
/// The [builder] receives the current [CarbonListItemControlState] so the custom
/// content can adapt its appearance (e.g. opacity, color) to the item's
/// interaction state.
///
/// The rendered content is capped to the `sizeMaxSizeLeadingTrailingSlot`
/// component token on both dimensions (96 dp on Orange, 72 dp on Orange
/// Compact).
///
/// Example:
/// ```dart
/// CarbonListItemTrailingContent(
///   (context, state) => MyCustomTrailingWidget(enabled: state != CarbonListItemControlState.disabled),
/// )
/// ```
class CarbonListItemTrailingContent extends CarbonListItemTrailing {
  /// Builder used to render the custom trailing content with the current [CarbonListItemControlState].
  final Widget Function(BuildContext context, CarbonListItemControlState state)
  builder;

  /// Creates a trailing content configuration.
  const CarbonListItemTrailingContent(this.builder);
}
