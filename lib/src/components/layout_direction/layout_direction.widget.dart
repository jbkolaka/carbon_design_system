import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'layout_direction.props.dart';
import 'layout_direction.styles.dart';

export 'layout_direction.props.dart';

/// Carbon LayoutDirection component.
///
/// Ported from Carbon React/Ember `LayoutDirection` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CLayoutDirection extends StatelessWidget {
  const CLayoutDirection({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'LayoutDirection',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
