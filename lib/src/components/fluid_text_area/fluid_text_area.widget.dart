import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'fluid_text_area.props.dart';
import 'fluid_text_area.styles.dart';

export 'fluid_text_area.props.dart';

/// Carbon FluidTextArea component.
///
/// Ported from Carbon React/Ember `FluidTextArea` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CFluidTextArea extends StatelessWidget {
  const CFluidTextArea({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'FluidTextArea',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
