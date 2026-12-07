import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'fluid_text_input.props.dart';
import 'fluid_text_input.styles.dart';

export 'fluid_text_input.props.dart';

/// Carbon FluidTextInput component.
///
/// Ported from Carbon React/Ember `FluidTextInput` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CFluidTextInput extends StatelessWidget {
  const CFluidTextInput({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'FluidTextInput',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
