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
import 'package:carbon_core/components/list_item/internal/carbon_list_item_types.dart';
import 'package:carbon_core/components/list_item/carbon_card_item.dart';
import 'package:carbon_core/components/list_item/carbon_list_item.dart';
import 'package:carbon_core/components/list_item/carbon_small_list_item.dart';

/// [Carbon Static Card Item Design Guidelines](https://r.orange.fr/r/S-carbon-doc-static-card-item)
///
/// **Reference design version : 0.3.0**
///
/// A compact card-formatted variant of [CarbonCardItem].
///
/// Compared to [CarbonCardItem], this variant omits `overline` and `extraLabel`
/// and reuses the restricted leading / trailing model from [CarbonSmallListItem],
/// while applying the card decoration defaults.
///
/// It always uses the grid margin for its horizontal padding, like an
/// edge-to-edge [CarbonSmallListItem].
///
/// - [leading] accepts [CarbonSmallListItemLeadingIcon] or
///   [CarbonSmallListItemLeadingImage].
/// - [trailing] accepts [CarbonSmallListItemTrailingIcon],
///   [CarbonSmallListItemTrailingImage], [CarbonSmallListItemTrailingText],
///   [CarbonSmallListItemTrailingBadge] or [CarbonSmallListItemTrailingTag].
///
/// ### Usage Example
///
/// ```dart
/// CarbonSmallCardItem(
///   label: 'Messagerie',
///   description: '3 notifications',
///   leading: CarbonSmallListItemLeadingIcon(Info()),
/// )
///
/// CarbonSmallCardItem(
///   label: 'Paiement',
///   trailing: CarbonSmallListItemTrailingText('99€'),
///   onTap: () {},
/// )
///
/// // Small card with an image loaded from the network and a custom
/// // placeholder shown while loading (and if loading fails)
/// CarbonSmallCardItem(
///   label: 'Product',
///   leading: CarbonSmallListItemLeadingImage.provider(
///     provider: NetworkImage('https://example.com/photo.jpg'),
///     semanticsLabel: 'Product photo',
///     placeholder: Image.asset('assets/placeholder.jpg'),
///   ),
/// )
/// ```
class CarbonSmallCardItem extends StatelessWidget {
  /// The mandatory main label displayed in the center column.
  final String label;

  /// Vertical alignment of all slots.
  final CarbonListItemContentAlignment contentAlignment;

  /// Visual decoration of the card. Defaults to
  /// [CarbonCardItemDefaults.decoration] (persistent background with a bottom
  /// divider). Pass `CarbonListItemDecorationBackground(divider: false)` to keep
  /// the background without the divider.
  final CarbonListItemDecoration decoration;

  /// Optional secondary text displayed below [label].
  final String? description;

  /// Optional leading content.
  final CarbonSmallListItemLeading? leading;

  /// Optional trailing content.
  final CarbonSmallListItemTrailing? trailing;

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

  /// Creates a compact Carbon card item.
  const CarbonSmallCardItem({
    super.key,
    required this.label,
    this.contentAlignment = CarbonCardItemDefaults.contentAlignment,
    this.decoration = CarbonCardItemDefaults.decoration,
    this.description,
    this.leading,
    this.trailing,
    this.helperText,
    this.boldLabel = false,
    this.enable = true,
    this.onTap,
    this.indicator = CarbonCardItemDefaults.indicator,
    this.skeleton = false,
  });

  @override
  Widget build(BuildContext context) {
    return CarbonSmallListItem(
      label: label,
      contentAlignment: contentAlignment,
      description: description,
      leading: leading,
      trailing: trailing,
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
