import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'flex_grid.props.dart';
import 'flex_grid.styles.dart';

export 'flex_grid.props.dart';

/// Carbon FlexGrid component.
///
/// Ported from Carbon React/Ember `FlexGrid` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CFlexGrid extends StatelessWidget {
  const CFlexGrid({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'FlexGrid',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
