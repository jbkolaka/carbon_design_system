import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'fluid_number_input.props.dart';
import 'fluid_number_input.styles.dart';

export 'fluid_number_input.props.dart';

/// Carbon FluidNumberInput component.
///
/// Ported from Carbon React/Ember `FluidNumberInput` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CFluidNumberInput extends StatelessWidget {
  const CFluidNumberInput({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'FluidNumberInput',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
