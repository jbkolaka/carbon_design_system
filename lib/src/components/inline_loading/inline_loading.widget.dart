import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import '../loading/index.dart';
import 'inline_loading.props.dart';
import 'inline_loading.styles.dart';

export 'inline_loading.props.dart';

/// Carbon inline loading indicator.
///
/// Mirrors `carbon-components-ember`'s `<InlineLoading>`.
class CInlineLoading extends StatelessWidget {
  const CInlineLoading({
    super.key,
    this.status = CInlineLoadingStatus.active,
    this.description,
    this.iconDescription,
  });

  final CInlineLoadingStatus status;
  final String? description;
  final String? iconDescription;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final iconLabel = iconDescription ?? (status == CInlineLoadingStatus.active ? 'loading' : status.name);

    Widget icon;
    switch (status) {
      case CInlineLoadingStatus.inactive:
        icon = const SizedBox(width: CInlineLoadingStyles.iconSize, height: CInlineLoadingStyles.iconSize);
        break;
      case CInlineLoadingStatus.active:
        icon = CLoading(
          active: true,
          small: true,
          withOverlay: false,
          description: iconLabel,
        );
        break;
      case CInlineLoadingStatus.finished:
        icon = _StatusIcon(color: tokens.supportSuccess, glyph: '✓', label: iconLabel);
        break;
      case CInlineLoadingStatus.error:
        icon = _StatusIcon(color: tokens.supportError, glyph: '!', label: iconLabel);
        break;
    }

    return Semantics(
      liveRegion: status != CInlineLoadingStatus.inactive,
      label: description ?? iconLabel,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(width: CInlineLoadingStyles.iconSize, height: CInlineLoadingStyles.iconSize, child: Center(child: icon)),
          if (description != null) ...[
            const SizedBox(width: CInlineLoadingStyles.gap),
            Flexible(
              child: Text(
                description!,
                style: TextStyle(fontSize: CInlineLoadingStyles.fontSize, color: tokens.textSecondary),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _StatusIcon extends StatelessWidget {
  const _StatusIcon({required this.color, required this.glyph, required this.label});

  final Color color;
  final String glyph;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      child: Container(
        width: CInlineLoadingStyles.iconSize,
        height: CInlineLoadingStyles.iconSize,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        alignment: Alignment.center,
        child: Text(
          glyph,
          style: const TextStyle(fontSize: 10, color: Color(0xFFFFFFFF), fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
