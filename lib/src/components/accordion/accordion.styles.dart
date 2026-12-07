import 'package:flutter/widgets.dart';
import '../../themes/variables.dart';

/// Carbon spacing and animation values used by [CAccordion].
abstract final class CAccordionStyles {
  static const EdgeInsets itemPadding = EdgeInsets.symmetric(
    horizontal: spacing05,
  );
  static const EdgeInsets bodyPadding = EdgeInsets.fromLTRB(
    spacing05,
    0,
    spacing05,
    spacing05,
  );

  static const double iconSize = spacing05;
  static const double smallHeaderHeight = spacing08;
  static const double mediumHeaderHeight = spacing09;
  static const double largeHeaderHeight = spacing10;
  static const Duration animationDuration = Duration(milliseconds: 180);
}
