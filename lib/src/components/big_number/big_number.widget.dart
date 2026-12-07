import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'big_number.props.dart';
import 'big_number.styles.dart';

export 'big_number.props.dart';

/// Carbon BigNumber component.
///
/// Ported from Carbon React/Ember `BigNumber` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CBigNumber extends StatelessWidget {
  const CBigNumber({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'BigNumber',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
