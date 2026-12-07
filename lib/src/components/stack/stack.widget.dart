import 'package:flutter/widgets.dart';

/// Carbon Stack layout component.
///
/// Mirrors `carbon-components-ember`'s `<Stack>`.
/// Supports vertical/horizontal orientation and a spacing gap.
class CStack extends StatelessWidget {
  const CStack({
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
        spaced.add(SizedBox(
          width: orientation == Axis.horizontal ? gap : 0,
          height: orientation == Axis.vertical ? gap : 0,
        ));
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
