import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'copy.props.dart';
import 'copy.styles.dart';

export 'copy.props.dart';

/// Carbon Copy component.
///
/// Ported from Carbon React/Ember `Copy` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CCopy extends StatelessWidget {
  const CCopy({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'Copy',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
