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

/// {@category Stack}
library;

import 'package:material_ui/material_ui.dart';

/// Carbon Stack layout component supporting vertical/horizontal orientation
/// and an explicit spacing [gap].
class CarbonStack extends StatelessWidget {
  const CarbonStack({
    super.key,
    required this.children,
    this.orientation = Axis.vertical,
    this.gap = 0,
    this.alignment = CrossAxisAlignment.start,
    this.mainAxisAlignment = MainAxisAlignment.start,
  });

  final List<Widget> children;
  final Axis orientation;
  final double gap;
  final CrossAxisAlignment alignment;
  final MainAxisAlignment mainAxisAlignment;

  @override
  Widget build(BuildContext context) {
    final spaced = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      spaced.add(children[i]);
      if (gap > 0 && i != children.length - 1) {
        spaced.add(
          SizedBox(
            width: orientation == Axis.horizontal ? gap : 0,
            height: orientation == Axis.vertical ? gap : 0,
          ),
        );
      }
    }

    if (orientation == Axis.horizontal) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: mainAxisAlignment,
        crossAxisAlignment: alignment,
        children: spaced,
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: mainAxisAlignment,
      crossAxisAlignment: alignment,
      children: spaced,
    );
  }
}
