import 'package:flutter/material.dart';
import '../icon/index.dart';
import '../resize_handle/index.dart';
import '../../themes/variables.dart';

import 'ui_shell.props.dart';
import 'ui_shell.styles.dart';

/// A UI shell with a fixed left navigation panel and a content area.
///
/// The left panel can be collapsed down to an icon rail, and collapses
/// automatically on narrow viewports. All colors come from the active
/// theme tokens and all spacing from the design system variables.
class CUiShell extends StatefulWidget {
  const CUiShell({super.key, required this.props, required this.child});

  /// Configuration of the left panel.
  final CUiShellProps props;

  /// The content shown next to the left panel.
  final Widget child;

  @override
  State<CUiShell> createState() => _CUiShellState();
}

class _CUiShellState extends State<CUiShell> {
  static const _totalParts = 100;
  static const _minPanelParts = 24;
  static const _maxPanelParts = 80;
  static const _defaultPanelParts = 32;

  late bool _collapsed = widget.props.collapsed;
  final ValueNotifier<int> _panelParts = ValueNotifier(_defaultPanelParts);
  double _availablePanelWidth = 0;

  @override
  void didUpdateWidget(covariant CUiShell oldWidget) {
    if (oldWidget.props.collapsed != widget.props.collapsed) {
      _collapsed = widget.props.collapsed;
    }
    super.didUpdateWidget(oldWidget);
  }

  void _toggleCollapsed() {
    setState(() => _collapsed = !_collapsed);
    widget.props.onToggleCollapsed?.call();
  }

  void _resizePanel(double delta) {
    if (_availablePanelWidth <= 0) return;
    final parts = (delta / (_availablePanelWidth / _totalParts)).round();
    final next = (_panelParts.value + parts)
        .clamp(_minPanelParts, _maxPanelParts)
        .toInt();
    if (next != _panelParts.value) _panelParts.value = next;
  }

  @override
  void dispose() {
    _panelParts.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < CUiShellStyles.narrowViewport;
        final collapsed = _collapsed || isNarrow;
        _availablePanelWidth =
            (constraints.maxWidth - CResizeHandleStyles.hitThickness).clamp(
              0.0,
              double.infinity,
            );

        return ValueListenableBuilder<int>(
          valueListenable: _panelParts,
          builder: (context, parts, _) {
            final panelWidth = collapsed
                ? CUiShellStyles.railWidth
                : _availablePanelWidth * parts / _totalParts;

            return Scaffold(
              backgroundColor: tokens.background,
              body: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (collapsed)
                    SizedBox(
                      width: CUiShellStyles.railWidth,
                      child: CUiShellLeftPanel(
                        props: widget.props,
                        collapsed: true,
                        width: CUiShellStyles.railWidth,
                        onToggle: _toggleCollapsed,
                      ),
                    )
                  else
                    Expanded(
                      flex: parts,
                      child: CUiShellLeftPanel(
                        props: widget.props,
                        collapsed: false,
                        width: panelWidth,
                        onToggle: _toggleCollapsed,
                      ),
                    ),
                  if (!collapsed)
                    CResizeHandle(
                      direction: CResizeHandleDirection.horizontal,
                      semanticLabel: 'Resize navigation panel',
                      onDrag: _resizePanel,
                    ),
                  Expanded(
                    flex: collapsed ? 1 : _totalParts - parts,
                    child: widget.child,
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

/// The left navigation panel of the [CUiShell].
class CUiShellLeftPanel extends StatelessWidget {
  const CUiShellLeftPanel({
    super.key,
    required this.props,
    required this.collapsed,
    required this.width,
    required this.onToggle,
  });

  /// Configuration of the panel.
  final CUiShellProps props;

  /// Whether the panel is shown as an icon only rail.
  final bool collapsed;

  /// Current width of the panel.
  final double width;

  /// Called when the collapse toggle is pressed.
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Container(
      width: width,
      color: tokens.layer01,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildHeader(context, tokens),
          _buildNavigation(context, tokens),
          _buildFooter(context, tokens),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppThemeTokens tokens) {
    return Container(
      height: CUiShellStyles.headerHeight,
      padding: EdgeInsets.symmetric(
        horizontal: collapsed
            ? spacing03
            : spacing05,
      ),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: tokens.borderSubtle00)),
      ),
      child: Row(
        children: [
          if (props.titleIcon != null) ...[
            Icon(
              props.titleIcon,
              size: CUiShellStyles.iconSize,
              color: tokens.iconPrimary,
            ),
            const SizedBox(width: spacing03),
          ],
          if (!collapsed && props.title != null)
            Expanded(
              child: Text(
                props.title!,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: tokens.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildNavigation(BuildContext context, AppThemeTokens tokens) {
    return Expanded(
      child: ListView.builder(
        padding: CUiShellStyles.listPadding,
        itemCount: props.items.length,
        itemBuilder: (context, index) {
          final item = props.items[index];
          final isSelected = index == props.selectedIndex;

          return Padding(
            padding: const EdgeInsets.only(
              bottom: spacing01,
            ),
            child: Material(
              color: isSelected ? tokens.layerSelected01 : Colors.transparent,
              child: InkWell(
                onTap: () => props.onSelect?.call(index),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: collapsed
                        ? spacing03
                        : spacing04,
                    vertical: spacing03,
                  ),
                  child: Row(
                    mainAxisAlignment: collapsed
                        ? MainAxisAlignment.center
                        : MainAxisAlignment.start,
                    children: [
                      Icon(
                        item.icon,
                        size: CUiShellStyles.iconSize,
                        color: isSelected
                            ? tokens.linkPrimary
                            : tokens.iconSecondary,
                      ),
                      if (!collapsed) ...[
                        const SizedBox(width: spacing04),
                        Expanded(
                          child: Text(
                            item.label,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: isSelected
                                      ? tokens.linkPrimary
                                      : tokens.textPrimary,
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFooter(BuildContext context, AppThemeTokens tokens) {
    return Container(
      padding: EdgeInsets.all(
        collapsed ? spacing03 : spacing04,
      ),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: tokens.borderSubtle00)),
      ),
      child: Align(
        alignment: collapsed ? Alignment.center : Alignment.centerLeft,
        child: IconButton(
          onPressed: onToggle,
          tooltip: collapsed ? 'Expand panel' : 'Collapse panel',
          icon: Icon(
            collapsed ? CIcons.chevronRight : CIcons.chevronLeft,
            size: CUiShellStyles.iconSize,
            color: tokens.iconSecondary,
          ),
        ),
      ),
    );
  }
}
