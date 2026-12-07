import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'combo_button.props.dart';
import 'combo_button.styles.dart';

export 'combo_button.props.dart';

/// Carbon ComboButton component.
///
/// Ported from Carbon React/Ember `ComboButton` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CComboButton extends StatelessWidget {
  const CComboButton({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'ComboButton',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
