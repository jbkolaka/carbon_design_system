import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'accordion_item.props.dart';
import 'accordion_item.styles.dart';

export 'accordion_item.props.dart';

/// Carbon AccordionItem component.
///
/// Ported from Carbon React/Ember `AccordionItem` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CAccordionItem extends StatelessWidget {
  const CAccordionItem({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'AccordionItem',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}
