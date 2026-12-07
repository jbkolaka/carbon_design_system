import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'list.styles.dart';

export 'list.props.dart';

/// Carbon ordered/unordered list.
///
/// Mirrors `carbon-components-ember`'s `<List>` / `<ListItem>`.
class CList extends StatelessWidget {
  const CList({
    super.key,
    required this.items,
    this.ordered = false,
    this.nested = false,
  });

  final List<Widget> items;
  final bool ordered;
  final bool nested;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < items.length; i++)
          Padding(
            padding: EdgeInsets.only(
              left: nested ? CListStyles.nestedIndent : 0,
              top: i == 0 ? 0 : CListStyles.itemSpacing,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: ordered ? 20 : 14,
                  child: Text(
                    ordered ? '${i + 1}.' : '•',
                    style: TextStyle(
                      fontSize: CListStyles.fontSize,
                      color: tokens.textPrimary,
                      height: CListStyles.lineHeight,
                    ),
                  ),
                ),
                Flexible(
                  child: DefaultTextStyle.merge(
                    style: TextStyle(
                      fontSize: CListStyles.fontSize,
                      color: tokens.textPrimary,
                      height: CListStyles.lineHeight,
                    ),
                    child: items[i],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// List item wrapper (Ember parity name).
class CListItem extends StatelessWidget {
  const CListItem({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}
