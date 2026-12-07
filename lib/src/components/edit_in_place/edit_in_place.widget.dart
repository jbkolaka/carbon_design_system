import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'edit_in_place.props.dart';
import 'edit_in_place.styles.dart';

export 'edit_in_place.props.dart';

/// Carbon EditInPlace component.
///
/// Ported from Carbon React/Ember `EditInPlace` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CEditInPlace extends StatelessWidget {
  const CEditInPlace({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'EditInPlace',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
