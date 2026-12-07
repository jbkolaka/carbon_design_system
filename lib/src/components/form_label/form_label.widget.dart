import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'form_label.props.dart';
import 'form_label.styles.dart';

export 'form_label.props.dart';

/// Carbon FormLabel component.
///
/// Ported from Carbon React/Ember `FormLabel` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CFormLabel extends StatelessWidget {
  const CFormLabel({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'FormLabel',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
