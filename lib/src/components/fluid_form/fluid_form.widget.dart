import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'fluid_form.props.dart';
import 'fluid_form.styles.dart';

export 'fluid_form.props.dart';

/// Carbon FluidForm component.
///
/// Ported from Carbon React/Ember `FluidForm` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CFluidForm extends StatelessWidget {
  const CFluidForm({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'FluidForm',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
