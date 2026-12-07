import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'hide_at_breakpoint.props.dart';
import 'hide_at_breakpoint.styles.dart';

export 'hide_at_breakpoint.props.dart';

/// Carbon HideAtBreakpoint component.
///
/// Ported from Carbon React/Ember `HideAtBreakpoint` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CHideAtBreakpoint extends StatelessWidget {
  const CHideAtBreakpoint({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'HideAtBreakpoint',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
