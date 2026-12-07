import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'fluid_search.props.dart';
import 'fluid_search.styles.dart';

export 'fluid_search.props.dart';

/// Carbon FluidSearch component.
///
/// Ported from Carbon React/Ember `FluidSearch` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CFluidSearch extends StatelessWidget {
  const CFluidSearch({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'FluidSearch',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
