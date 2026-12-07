import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'form_group.props.dart';
import 'form_group.styles.dart';

export 'form_group.props.dart';

/// Carbon FormGroup component.
///
/// Ported from Carbon React/Ember `FormGroup` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CFormGroup extends StatelessWidget {
  const CFormGroup({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'FormGroup',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
