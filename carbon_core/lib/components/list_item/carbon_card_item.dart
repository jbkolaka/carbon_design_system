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

/// {@category Card item}
library;

import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/list_item/internal/carbon_list_item_state.dart';
import 'package:carbon_core/components/list_item/internal/carbon_list_item_types.dart';
import 'package:carbon_core/components/list_item/leading/carbon_list_item_leading.dart';
import 'package:carbon_core/components/list_item/carbon_list_item.dart';
import 'package:carbon_core/components/list_item/trailing/carbon_list_item_trailing.dart';

/// Default values for [CarbonCardItem].
class CarbonCardItemDefaults {
  CarbonCardItemDefaults._();

  /// Default content alignment.
  static const contentAlignment = CarbonListItemDefaults.contentAlignment;

  /// Default navigation indicator.
  static const CarbonListItemIndicator indicator =
      CarbonListItemIndicatorNext();

  /// Default decoration — a persistent background with a bottom divider.
  static const CarbonListItemDecoration decoration =
      CarbonListItemDecorationBackground();
}

/// [Carbon Static Card Item Design Guidelines](https://r.orange.fr/r/S-carbon-doc-static-card-item)
///
/// [Carbon Navigation Card Item Design Guidelines](https://r.orange.fr/r/S-carbon-doc-navigation-card-item)
///
///
/// **Reference design version : 0.3.0**
///
/// A card-formatted variant of [CarbonListItem].
///
/// `CarbonCardItem` keeps the rich content model of `list item` — overline,
/// label, extra label, description, leading and trailing slots — while applying
/// the card decoration defaults. It is ideal for read-only summaries,
/// grouped content and navigable cards with stronger visual emphasis.
///
/// The component keeps the default list-item density and always uses the grid
/// margin for its horizontal padding, like an edge-to-edge [CarbonListItem].
///
/// ### Usage Example
///
/// ```dart
/// CarbonCardItem(
///   label: 'Plan 200 Go',
///   overline: 'Mobile',
///   extraLabel: 'Sans engagement',
///   description: '5G en France et en Europe',
///   leading: CarbonListItemLeadingIcon(Positive()),
/// )
///
/// CarbonCardItem(
///   label: 'Voir le détail',
///   description: 'Ouvre une nouvelle page',
///   onTap: () {},
/// )
///
/// CarbonCardItem.labelContent(
///   labelContent: (context, state) => Text('Custom label content'),
///   description: 'Ouvre une nouvelle page',
/// )
///
/// // Card with an image loaded from the network and a custom
/// // placeholder shown while loading (and if loading fails)
/// CarbonCardItem(
///   label: 'Product',
///   leading: CarbonListItemLeadingImage.provider(
///     provider: NetworkImage('https://example.com/photo.jpg'),
///     semanticsLabel: 'Product photo',
///     placeholder: Image.asset('assets/placeholder.jpg'),
///   ),
/// )
/// ```
class CarbonCardItem extends StatelessWidget {
  /// The mandatory main label displayed in the center column.
  ///
  /// Mutually exclusive with [labelContent] — use [CarbonCardItem.labelContent]
  /// to provide fully custom content instead of a plain text label.
  final String? label;

  /// Optional fully custom content replacing the plain text [label].
  ///
  /// The builder receives the current [CarbonListItemControlState].
  final Widget Function(BuildContext context, CarbonListItemControlState state)?
  labelContent;

  /// Vertical alignment of all slots.
  final CarbonListItemContentAlignment contentAlignment;

  /// Visual decoration of the card. Defaults to
  /// [CarbonCardItemDefaults.decoration] (persistent background with a bottom
  /// divider). Pass `CarbonListItemDecorationBackground(divider: false)` to keep
  /// the background without the divider.
  final CarbonListItemDecoration decoration;

  /// Optional text displayed above [label] in a smaller, muted style.
  final String? overline;

  /// Optional strong accompanying label displayed between [label] and [description].
  final String? extraLabel;

  /// Optional secondary text displayed below [label] / [extraLabel].
  final String? description;

  /// Optional content at the start of the row.
  final CarbonListItemLeading? leading;

  /// Optional content at the end of the row.
  final CarbonListItemTrailing? trailing;

  /// Optional fully custom content displayed right after [description], inside
  /// the center text column.
  ///
  /// The builder receives the current [CarbonListItemControlState].
  final Widget Function(BuildContext context, CarbonListItemControlState state)?
  belowTextContent;

  /// Optional fully custom content displayed below the main row, full-width,
  /// but still inside the item's background/border area.
  ///
  /// The builder receives the current [CarbonListItemControlState].
  final Widget Function(BuildContext context, CarbonListItemControlState state)?
  bottomContent;

  /// Optional helper text displayed below the row.
  final String? helperText;

  /// Whether [label] is rendered in bold. Defaults to `false`.
  final bool boldLabel;

  /// Whether the item is interactive. Defaults to `true`.
  final bool enable;

  /// Callback invoked when the card is tapped.
  final VoidCallback? onTap;

  /// Navigation indicator shown when [onTap] is provided.
  final CarbonListItemIndicator indicator;

  /// Whether to display the card item's skeleton.
  final bool skeleton;

  /// Creates an Carbon card item.
  const CarbonCardItem({
    super.key,
    required String label,
    this.contentAlignment = CarbonCardItemDefaults.contentAlignment,
    this.decoration = CarbonCardItemDefaults.decoration,
    this.overline,
    this.extraLabel,
    this.description,
    this.belowTextContent,
    this.leading,
    this.trailing,
    this.bottomContent,
    this.helperText,
    this.boldLabel = false,
    this.enable = true,
    this.onTap,
    this.indicator = CarbonCardItemDefaults.indicator,
    this.skeleton = false,
    // Field is nullable for the .labelContent constructor; the parameter stays
    // non-nullable so that `label: null` is a compile-time error.
    // ignore: prefer_initializing_formals
  }) : label = label,
       labelContent = null;

  /// Creates an Carbon card item with fully custom [labelContent] instead of a
  /// plain text label.
  const CarbonCardItem.labelContent({
    super.key,
    required Widget Function(
      BuildContext context,
      CarbonListItemControlState state,
    )
    labelContent,
    this.contentAlignment = CarbonCardItemDefaults.contentAlignment,
    this.decoration = CarbonCardItemDefaults.decoration,
    this.overline,
    this.extraLabel,
    this.description,
    this.belowTextContent,
    this.leading,
    this.trailing,
    this.bottomContent,
    this.helperText,
    this.boldLabel = false,
    this.enable = true,
    this.onTap,
    this.indicator = CarbonCardItemDefaults.indicator,
    this.skeleton = false,
  }) : label = null,
       // Field is nullable for the default constructor; the parameter stays
       // non-nullable so that `labelContent: null` is a compile-time error.
       // ignore: prefer_initializing_formals
       labelContent = labelContent;

  @override
  Widget build(BuildContext context) {
    if (labelContent != null) {
      return CarbonListItem.labelContent(
        labelContent: labelContent!,
        size: CarbonListItemSize.defaultSize,
        contentAlignment: contentAlignment,
        overline: overline,
        extraLabel: extraLabel,
        description: description,
        belowTextContent: belowTextContent,
        leading: leading,
        trailing: trailing,
        bottomContent: bottomContent,
        decoration: decoration,
        helperText: helperText,
        boldLabel: boldLabel,
        enable: enable,
        onTap: onTap,
        indicator: indicator,
        card: true,
        skeleton: skeleton,
      );
    }
    return CarbonListItem(
      // Safe: the constructors guarantee label != null when labelContent == null.
      label: label!,
      size: CarbonListItemSize.defaultSize,
      contentAlignment: contentAlignment,
      overline: overline,
      extraLabel: extraLabel,
      description: description,
      belowTextContent: belowTextContent,
      leading: leading,
      trailing: trailing,
      bottomContent: bottomContent,
      decoration: decoration,
      helperText: helperText,
      boldLabel: boldLabel,
      enable: enable,
      onTap: onTap,
      indicator: indicator,
      card: true,
      skeleton: skeleton,
    );
  }
}
