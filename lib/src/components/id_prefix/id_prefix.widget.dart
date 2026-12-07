import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'id_prefix.props.dart';
import 'id_prefix.styles.dart';

export 'id_prefix.props.dart';

/// Carbon IdPrefix component.
///
/// Ported from Carbon React/Ember `IdPrefix` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CIdPrefix extends StatelessWidget {
  const CIdPrefix({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'IdPrefix',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
