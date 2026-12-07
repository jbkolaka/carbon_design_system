import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'shape_indicator.props.dart';
import 'shape_indicator.styles.dart';

export 'shape_indicator.props.dart';

/// Carbon ShapeIndicator component.
///
/// Ported from Carbon React/Ember `ShapeIndicator` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CShapeIndicator extends StatelessWidget {
  const CShapeIndicator({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'ShapeIndicator',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
