import 'package:flutter/widgets.dart';
import '../../themes/variables.dart';

/// Spacing and geometry values for [CAILabel].
abstract final class CAILabelStyles {
  static const double iconSize = spacing05;
  static const double panelMaxWidth = 320;
  static const double panelRadius = 0;
  static const Duration animationDuration = Duration(milliseconds: 160);

  static const EdgeInsets compactPadding = EdgeInsets.symmetric(
    horizontal: spacing03,
    vertical: spacing02,
  );
  static const EdgeInsets standardPadding = EdgeInsets.symmetric(
    horizontal: spacing04,
    vertical: spacing03,
  );
  static const EdgeInsets panelPadding = EdgeInsets.all(
    spacing05,
  );
}
