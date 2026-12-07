import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'form_item.props.dart';
import 'form_item.styles.dart';

export 'form_item.props.dart';

/// Carbon FormItem component.
///
/// Ported from Carbon React/Ember `FormItem` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CFormItem extends StatelessWidget {
  const CFormItem({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'FormItem',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
