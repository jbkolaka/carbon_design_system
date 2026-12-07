import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'overflow_handler.props.dart';
import 'overflow_handler.styles.dart';

export 'overflow_handler.props.dart';

/// Carbon OverflowHandler component.
///
/// Ported from Carbon React/Ember `OverflowHandler` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class COverflowHandler extends StatelessWidget {
  const COverflowHandler({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'OverflowHandler',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
