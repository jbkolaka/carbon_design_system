import 'package:flutter/widgets.dart';
import '../../themes/variables.dart';

/// Layout values for [CUiShellHeader], based on Carbon spacing variables.
abstract final class CUiShellHeaderStyles {
  static const double height = spacing09;
  static const double iconSize = spacing06;
  static const double horizontalPadding = spacing05;
  static const double linkHorizontalPadding = spacing05;
  static const double actionWidth = spacing09;

  static const EdgeInsets linkPadding = EdgeInsets.symmetric(
    horizontal: linkHorizontalPadding,
  );
}
