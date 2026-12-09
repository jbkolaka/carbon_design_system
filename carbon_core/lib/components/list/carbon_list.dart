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

/// {@category List}
library;

import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Carbon ordered or unordered list.
class CarbonList extends StatelessWidget {
  const CarbonList({
    super.key,
    required this.items,
    this.ordered = false,
    this.nested = false,
  });

  final List<Widget> items;
  final bool ordered;
  final bool nested;

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).list;
    final baseStyle = theme.typographyTokens
        .typeBodyDefaultMedium(context)
        .copyWith(color: tokens.colorText);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < items.length; i++)
          Padding(
            padding: EdgeInsets.only(
              left: nested ? tokens.spaceNestedIndent : 0,
              top: i == 0 ? 0 : tokens.spaceItemGap,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: ordered ? 20 : 14,
                  child: Text(
                    ordered ? '${i + 1}.' : '•',
                    style: baseStyle.copyWith(color: tokens.colorMarker),
                  ),
                ),
                Flexible(
                  child: DefaultTextStyle.merge(
                    style: baseStyle,
                    child: items[i],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Wrapper representing a single list item inside [CarbonList].
class CarbonListItem extends StatelessWidget {
  const CarbonListItem({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}
