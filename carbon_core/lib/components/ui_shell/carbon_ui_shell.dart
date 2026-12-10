//
// Software Name: Carbon Design System Flutter
// SPDX-FileCopyrightText: Copyright (c) IBM Corp.
// SPDX-License-Identifier: Apache-2.0
//
// This software is distributed under the Apache-2.0 license,
// the text of which is available at https://www.apache.org/licenses/LICENSE-2.0
// or see the "LICENSE" file for more details.
//
// Software description: Flutter library of reusable graphical components
//

/// {@category UI Shell}
library;

import 'package:carbon_core/components/resize_handle/carbon_resize_handle.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// A single navigation entry rendered in [CarbonUiShell].
class CarbonUiShellNavItem {
  const CarbonUiShellNavItem({
    required this.label,
    required this.icon,
    this.description,
  });

  final String label;
  final IconData icon;
  final String? description;
}

/// UI shell with a resizable/collapsible left navigation panel and content area.
class CarbonUiShell extends StatefulWidget {
  const CarbonUiShell({
    super.key,
    required this.items,
    required this.child,
    this.title,
    this.titleIcon,
    this.selectedIndex = 0,
    this.collapsed = false,
    this.onSelect,
    this.onToggleCollapsed,
  });

  final List<CarbonUiShellNavItem> items;
  final Widget child;
  final String? title;
  final IconData? titleIcon;
  final int selectedIndex;
  final bool collapsed;
  final ValueChanged<int>? onSelect;
  final VoidCallback? onToggleCollapsed;

  @override
  State<CarbonUiShell> createState() => _CarbonUiShellState();
}

class _CarbonUiShellState extends State<CarbonUiShell> {
  static const _totalParts = 100;
  static const _minPanelParts = 24;
  static const _maxPanelParts = 80;
  static const _defaultPanelParts = 32;

  late bool _collapsed = widget.collapsed;
  final ValueNotifier<int> _panelParts = ValueNotifier(_defaultPanelParts);
  double _availablePanelWidth = 0;

  @override
  void didUpdateWidget(covariant CarbonUiShell oldWidget) {
    if (oldWidget.collapsed != widget.collapsed) {
      _collapsed = widget.collapsed;
    }
    super.didUpdateWidget(oldWidget);
  }

  void _toggleCollapsed() {
    setState(() => _collapsed = !_collapsed);
    widget.onToggleCollapsed?.call();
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
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).uiShell;
    final resizeTokens = theme.componentsTokens(context).resizeHandle;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < tokens.sizeNarrowViewport;
        final collapsed = _collapsed || isNarrow;
        _availablePanelWidth =
            (constraints.maxWidth - resizeTokens.sizeHitThickness).clamp(
              0.0,
              double.infinity,
            );

        return ValueListenableBuilder<int>(
          valueListenable: _panelParts,
          builder: (context, parts, _) {
            final panelWidth = collapsed
                ? tokens.sizeRailWidth
                : _availablePanelWidth * parts / _totalParts;

            return Scaffold(
              backgroundColor: theme.colorScheme(context).background,
              body: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (collapsed)
                    SizedBox(
                      width: tokens.sizeRailWidth,
                      child: CarbonUiShellLeftPanel(
                        items: widget.items,
                        title: widget.title,
                        titleIcon: widget.titleIcon,
                        selectedIndex: widget.selectedIndex,
                        onSelect: widget.onSelect,
                        collapsed: true,
                        width: tokens.sizeRailWidth,
                        onToggle: _toggleCollapsed,
                      ),
                    )
                  else
                    Expanded(
                      flex: parts,
                      child: CarbonUiShellLeftPanel(
                        items: widget.items,
                        title: widget.title,
                        titleIcon: widget.titleIcon,
                        selectedIndex: widget.selectedIndex,
                        onSelect: widget.onSelect,
                        collapsed: false,
                        width: panelWidth,
                        onToggle: _toggleCollapsed,
                      ),
                    ),
                  if (!collapsed)
                    CarbonResizeHandle(
                      direction: CarbonResizeHandleDirection.horizontal,
                      semanticsLabel: 'Resize navigation panel',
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

/// Left navigation panel of [CarbonUiShell].
class CarbonUiShellLeftPanel extends StatelessWidget {
  const CarbonUiShellLeftPanel({
    super.key,
    required this.items,
    required this.collapsed,
    required this.width,
    required this.onToggle,
    this.title,
    this.titleIcon,
    this.selectedIndex = 0,
    this.onSelect,
  });

  final List<CarbonUiShellNavItem> items;
  final String? title;
  final IconData? titleIcon;
  final int selectedIndex;
  final ValueChanged<int>? onSelect;
  final bool collapsed;
  final double width;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).uiShell;

    return Container(
      width: width,
      color: tokens.colorPanelBg,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildHeader(context),
          _buildNavigation(context),
          _buildFooter(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).uiShell;
    final space = theme.spaceScheme(context);

    return Container(
      height: tokens.sizeHeaderHeight,
      padding: EdgeInsets.symmetric(
        horizontal: collapsed
            ? space.fixedExtraSmall
            : tokens.spacePaddingInline,
      ),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: tokens.colorPanelBorder)),
      ),
      child: Row(
        children: [
          if (titleIcon != null) ...[
            Icon(titleIcon, size: 20, color: tokens.colorIcon),
            SizedBox(width: space.fixedExtraSmall),
          ],
          if (!collapsed && title != null)
            Expanded(
              child: Text(
                title!,
                overflow: TextOverflow.ellipsis,
                style: theme.typographyTokens
                    .typeHeadingSmall(context)
                    .copyWith(color: tokens.colorText),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildNavigation(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).uiShell;
    final colors = theme.colorScheme(context);
    final space = theme.spaceScheme(context);

    return Expanded(
      child: ListView.builder(
        padding: EdgeInsets.symmetric(vertical: space.fixedExtraSmall),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          final isSelected = index == selectedIndex;

          return Padding(
            padding: const EdgeInsets.only(bottom: 2),
            child: Material(
              color: isSelected
                  ? tokens.colorNavSelectedBg
                  : ColorRawTokens.transparent,
              child: InkWell(
                onTap: () => onSelect?.call(index),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: collapsed
                        ? space.fixedExtraSmall
                        : space.fixedSmall,
                    vertical: space.fixedExtraSmall,
                  ),
                  child: Row(
                    mainAxisAlignment: collapsed
                        ? MainAxisAlignment.center
                        : MainAxisAlignment.start,
                    children: [
                      Icon(
                        item.icon,
                        size: 20,
                        color: isSelected
                            ? colors.linkPrimary
                            : tokens.colorTextSecondary,
                      ),
                      if (!collapsed) ...[
                        SizedBox(width: space.fixedSmall),
                        Expanded(
                          child: Text(
                            item.label,
                            overflow: TextOverflow.ellipsis,
                            style: theme.typographyTokens
                                .typeBodyDefaultMedium(context)
                                .copyWith(
                                  color: isSelected
                                      ? colors.linkPrimary
                                      : tokens.colorText,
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

  Widget _buildFooter(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).uiShell;
    final space = theme.spaceScheme(context);

    return Container(
      padding: EdgeInsets.all(
        collapsed ? space.fixedExtraSmall : space.fixedSmall,
      ),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: tokens.colorPanelBorder)),
      ),
      child: Align(
        alignment: collapsed ? Alignment.center : Alignment.centerLeft,
        child: IconButton(
          onPressed: onToggle,
          tooltip: collapsed ? 'Expand panel' : 'Collapse panel',
          icon: Icon(
            collapsed ? Icons.chevron_right : Icons.chevron_left,
            size: 20,
            color: tokens.colorTextSecondary,
          ),
        ),
      ),
    );
  }
}
