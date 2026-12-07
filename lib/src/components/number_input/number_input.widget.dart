import 'package:flutter/widgets.dart';
import '../../themes/theme.dart';
import 'number_input.props.dart';
import 'number_input.styles.dart';
export 'number_input.props.dart';

/// Carbon NumberInput component.
///
/// Ported from Carbon React `NumberInput` as a Flutter widget.
class CNumberInput extends StatelessWidget {
  const CNumberInput({super.key, this.child, this.label, this.disabled = false});
  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'NumberInput',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
}
