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

/// {@category Charts}
library;

import 'package:carbon_core/components/sankey_chart/internal/carbon_sankey_chart_painter.dart';
import 'package:carbon_core/components/utilities/chart_utils.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_chart_tokens.dart';
import 'package:carbon_global_raw_tokens/dimension_raw_tokens.dart';
import 'package:material_ui/material_ui.dart';

/// Single node in a [CarbonSankeyChart] flow network.
class CarbonSankeyNode {
  const CarbonSankeyNode({
    required this.id,
    required this.label,
    this.color,
    this.column,
  });

  final String id;
  final String label;
  final Color? color;
  final int? column;
}

/// Directed weighted flow link between two [CarbonSankeyNode] instances.
class CarbonSankeyLink {
  const CarbonSankeyLink({
    required this.sourceId,
    required this.targetId,
    required this.value,
    this.color,
    this.label,
  });

  final String sourceId;
  final String targetId;
  final double value;
  final Color? color;
  final String? label;
}

/// High-level flow tuple used by [CarbonSankeyChart.fromFlows].
class CarbonSankeyFlow {
  const CarbonSankeyFlow({
    required this.source,
    required this.target,
    required this.value,
    this.color,
  });

  final String source;
  final String target;
  final double value;
  final Color? color;
}

/// Interactive Carbon Design System Sankey diagram widget.
///
/// Visualizes multi-stage weighted flows across network columns with
/// configurable node geometry, hover highlights, and tooltips.
class CarbonSankeyChart extends StatefulWidget {
  const CarbonSankeyChart({
    super.key,
    required this.nodes,
    required this.links,
    this.title,
    this.height = 360.0,
    this.nodeWidth = 16.0,
    this.nodePadding = 12.0,
    this.showLabels = true,
    this.showValues = true,
    this.showTooltips = true,
    this.showLegend = false,
  });

  /// Builds a [CarbonSankeyChart] directly from high-level [CarbonSankeyFlow]s.
  factory CarbonSankeyChart.fromFlows({
    Key? key,
    required List<CarbonSankeyFlow> flows,
    String? title,
    double height = 360.0,
    double nodeWidth = 16.0,
    double nodePadding = 12.0,
    bool showLabels = true,
    bool showValues = true,
    bool showTooltips = true,
    bool showLegend = false,
  }) {
    final nodeMap = <String, CarbonSankeyNode>{};
    final links = <CarbonSankeyLink>[];

    for (final flow in flows) {
      nodeMap.putIfAbsent(
        flow.source,
        () => CarbonSankeyNode(
          id: flow.source,
          label: flow.source,
          color: flow.color,
        ),
      );
      nodeMap.putIfAbsent(
        flow.target,
        () => CarbonSankeyNode(id: flow.target, label: flow.target),
      );
      links.add(
        CarbonSankeyLink(
          sourceId: flow.source,
          targetId: flow.target,
          value: flow.value,
          color: flow.color,
        ),
      );
    }

    return CarbonSankeyChart(
      key: key,
      nodes: nodeMap.values.toList(),
      links: links,
      title: title,
      height: height,
      nodeWidth: nodeWidth,
      nodePadding: nodePadding,
      showLabels: showLabels,
      showValues: showValues,
      showTooltips: showTooltips,
      showLegend: showLegend,
    );
  }

  final List<CarbonSankeyNode> nodes;
  final List<CarbonSankeyLink> links;
  final String? title;
  final double height;
  final double nodeWidth;
  final double nodePadding;
  final bool showLabels;
  final bool showValues;
  final bool showTooltips;
  final bool showLegend;

  @override
  State<CarbonSankeyChart> createState() => _CarbonSankeyChartState();
}

class _CarbonSankeyChartState extends State<CarbonSankeyChart> {
  CarbonSankeyHoveredElement? _hovered;

  void _onHover(Offset localPosition, CarbonSankeyComputedLayout layout) {
    if (!widget.showTooltips) return;

    for (final node in layout.nodes) {
      if (node.rect.contains(localPosition)) {
        if (_hovered is! CarbonSankeyHoveredNode ||
            (_hovered as CarbonSankeyHoveredNode).node.id != node.id) {
          setState(() {
            _hovered = CarbonSankeyHoveredNode(
              node: node,
              position: Offset(node.rect.center.dx, node.rect.top),
            );
          });
        }
        return;
      }
    }

    for (final link in layout.links) {
      if (link.path.contains(localPosition)) {
        if (_hovered is! CarbonSankeyHoveredLink ||
            (_hovered as CarbonSankeyHoveredLink).link.sourceId !=
                link.sourceId ||
            (_hovered as CarbonSankeyHoveredLink).link.targetId !=
                link.targetId) {
          setState(() {
            _hovered = CarbonSankeyHoveredLink(
              link: link,
              position: localPosition,
            );
          });
        }
        return;
      }
    }

    if (_hovered != null) {
      setState(() => _hovered = null);
    }
  }

  void _onExit() {
    if (_hovered != null) {
      setState(() => _hovered = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final chartTokens = theme.componentsTokens(context).chart;
    final colors = theme.colorScheme(context);
    final space = theme.spaceScheme(context);
    final typography = theme.typographyTokens;
    const palette = CarbonChartUtils.categoricalPalette;

    return LayoutBuilder(
      builder: (context, constraints) {
        final chartWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : 600.0;
        final canvasSize = Size(chartWidth, widget.height);

        final layout = computeSankeyLayout(
          nodes: widget.nodes,
          links: widget.links,
          nodeWidth: widget.nodeWidth,
          nodePadding: widget.nodePadding,
          canvasSize: canvasSize,
          palette: palette,
        );

        return SizedBox(
          width: chartWidth,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: chartTokens.spacePadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.title != null && widget.title!.isNotEmpty) ...[
                  Padding(
                    padding: EdgeInsets.only(bottom: space.fixedExtraSmall),
                    child: Text(
                      widget.title!,
                      style: typography
                          .typeHeadingSmall(context)
                          .copyWith(color: chartTokens.colorTitle),
                    ),
                  ),
                ],
                if (widget.showLegend && widget.nodes.isNotEmpty) ...[
                  Padding(
                    padding: EdgeInsets.only(bottom: space.fixedSmall),
                    child: Wrap(
                      spacing: space.fixedMedium,
                      runSpacing: space.fixedExtraSmall,
                      children: [
                        for (final node in layout.nodes)
                          CarbonChartLegendItem(
                            name: node.label,
                            color: node.color,
                            textColor: chartTokens.colorLabel,
                          ),
                      ],
                    ),
                  ),
                ],
                SizedBox(
                  height: widget.height,
                  width: chartWidth,
                  child: MouseRegion(
                    onHover: (event) => _onHover(event.localPosition, layout),
                    onExit: (_) => _onExit(),
                    child: GestureDetector(
                      onTapDown: (details) =>
                          _onHover(details.localPosition, layout),
                      onPanUpdate: (details) =>
                          _onHover(details.localPosition, layout),
                      onPanEnd: (_) => _onExit(),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          CustomPaint(
                            size: canvasSize,
                            painter: CarbonSankeyChartPainter(
                              layout: layout,
                              showLabels: widget.showLabels,
                              showValues: widget.showValues,
                              chartTokens: chartTokens,
                              colorScheme: colors,
                              hovered: _hovered,
                            ),
                          ),
                          if (_hovered != null && widget.showTooltips)
                            _buildTooltip(chartTokens, canvasSize),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTooltip(CarbonChartTokens chartTokens, Size canvasSize) {
    final h = _hovered!;
    const tooltipWidth = 160.0;
    const tooltipHeight = 60.0;

    double left = h.position.dx - (tooltipWidth / 2);
    double top = h.position.dy - tooltipHeight - 12;

    if (left < 8) left = 8;
    if (left + tooltipWidth > canvasSize.width - 8) {
      left = canvasSize.width - tooltipWidth - 8;
    }
    if (top < 0) top = h.position.dy + 14;

    final tooltipStyle = TextStyle(
      fontSize:
          DimensionRawTokens.dimension150 -
          DimensionRawTokens.dimensionOutOfSystem25,
      color: chartTokens.colorTooltipText,
    );

    final Widget content;
    if (h is CarbonSankeyHoveredNode) {
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: h.node.color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  h.node.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: tooltipStyle.copyWith(
                    fontSize: DimensionRawTokens.dimension150,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            'Total: ${CarbonChartUtils.formatValue(h.node.value)}',
            style: tooltipStyle,
          ),
        ],
      );
    } else {
      final link = (h as CarbonSankeyHoveredLink).link;
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${link.sourceLabel} → ${link.targetLabel}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: tooltipStyle.copyWith(
              fontSize: DimensionRawTokens.dimension150,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            'Flow: ${CarbonChartUtils.formatValue(link.value)}',
            style: tooltipStyle,
          ),
        ],
      );
    }

    return CarbonChartTooltipCard(
      left: left,
      top: top,
      width: tooltipWidth,
      child: content,
    );
  }
}
