import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'fluid_combo_box.props.dart';
import 'fluid_combo_box.styles.dart';

export 'fluid_combo_box.props.dart';

/// Carbon FluidComboBox component.
///
/// Ported from Carbon React/Ember `FluidComboBox` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CFluidComboBox extends StatelessWidget {
  const CFluidComboBox({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'FluidComboBox',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
