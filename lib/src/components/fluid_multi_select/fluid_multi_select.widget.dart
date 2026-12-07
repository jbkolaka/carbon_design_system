import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'fluid_multi_select.props.dart';
import 'fluid_multi_select.styles.dart';

export 'fluid_multi_select.props.dart';

/// Carbon FluidMultiSelect component.
///
/// Ported from Carbon React/Ember `FluidMultiSelect` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CFluidMultiSelect extends StatelessWidget {
  const CFluidMultiSelect({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'FluidMultiSelect',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
