import 'package:flutter/widgets.dart';

class CStackProps {
  const CStackProps({
    this.orientation = Axis.vertical,
    this.gap = 0,
    this.alignment = CrossAxisAlignment.start,
    this.mainAxisAlignment = MainAxisAlignment.start,
  });

  final Axis orientation;
  final double gap;
  final CrossAxisAlignment alignment;
  final MainAxisAlignment mainAxisAlignment;
}
