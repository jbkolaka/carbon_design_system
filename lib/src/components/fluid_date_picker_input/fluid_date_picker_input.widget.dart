import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'fluid_date_picker_input.props.dart';
import 'fluid_date_picker_input.styles.dart';

export 'fluid_date_picker_input.props.dart';

/// Carbon FluidDatePickerInput component.
///
/// Ported from Carbon React/Ember `FluidDatePickerInput` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CFluidDatePickerInput extends StatelessWidget {
  const CFluidDatePickerInput({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'FluidDatePickerInput',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
