import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'fluid_select.props.dart';
import 'fluid_select.styles.dart';

export 'fluid_select.props.dart';

/// Carbon FluidSelect component.
///
/// Ported from Carbon React/Ember `FluidSelect` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CFluidSelect extends StatelessWidget {
  const CFluidSelect({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'FluidSelect',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
