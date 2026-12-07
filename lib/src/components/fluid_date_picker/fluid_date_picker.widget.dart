import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'fluid_date_picker.props.dart';
import 'fluid_date_picker.styles.dart';

export 'fluid_date_picker.props.dart';

/// Carbon FluidDatePicker component.
///
/// Ported from Carbon React/Ember `FluidDatePicker` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CFluidDatePicker extends StatelessWidget {
  const CFluidDatePicker({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'FluidDatePicker',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
