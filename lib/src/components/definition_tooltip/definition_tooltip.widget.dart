import 'package:flutter/widgets.dart';
import '../../themes/theme.dart';
import 'definition_tooltip.props.dart';
import 'definition_tooltip.styles.dart';
export 'definition_tooltip.props.dart';

/// Carbon DefinitionTooltip component.
///
/// Ported from Carbon React `DefinitionTooltip` as a Flutter widget.
class CDefinitionTooltip extends StatelessWidget {
  const CDefinitionTooltip({super.key, this.child, this.label, this.disabled = false});
  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'DefinitionTooltip',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
}
