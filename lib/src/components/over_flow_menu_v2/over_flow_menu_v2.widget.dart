import 'package:flutter/widgets.dart';
import '../../themes/theme.dart';
import 'over_flow_menu_v2.props.dart';
import 'over_flow_menu_v2.styles.dart';
export 'over_flow_menu_v2.props.dart';

/// Carbon OverFlowMenuV2 component.
///
/// Ported from Carbon React `OverFlowMenuV2` as a Flutter widget.
class COverFlowMenuV2 extends StatelessWidget {
  const COverFlowMenuV2({super.key, this.child, this.label, this.disabled = false});
  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'OverFlowMenuV2',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
}
