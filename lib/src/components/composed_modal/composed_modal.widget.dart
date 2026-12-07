import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'composed_modal.props.dart';
import 'composed_modal.styles.dart';

export 'composed_modal.props.dart';

/// Carbon ComposedModal component.
///
/// Ported from Carbon React/Ember `ComposedModal` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CComposedModal extends StatelessWidget {
  const CComposedModal({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'ComposedModal',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
