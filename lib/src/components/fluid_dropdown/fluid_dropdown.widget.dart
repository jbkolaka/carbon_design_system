import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'fluid_dropdown.props.dart';
import 'fluid_dropdown.styles.dart';

export 'fluid_dropdown.props.dart';

/// Carbon FluidDropdown component.
///
/// Ported from Carbon React/Ember `FluidDropdown` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CFluidDropdown extends StatelessWidget {
  const CFluidDropdown({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'FluidDropdown',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
