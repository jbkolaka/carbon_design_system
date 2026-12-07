import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'fluid_time_picker_select.props.dart';
import 'fluid_time_picker_select.styles.dart';

export 'fluid_time_picker_select.props.dart';

/// Carbon FluidTimePickerSelect component.
///
/// Ported from Carbon React/Ember `FluidTimePickerSelect` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CFluidTimePickerSelect extends StatelessWidget {
  const CFluidTimePickerSelect({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'FluidTimePickerSelect',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
