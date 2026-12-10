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

/// @nodoc
library;

import 'dart:math' as math;

import 'package:carbon_core/components/sankey_chart/carbon_sankey_chart.dart';
import 'package:carbon_core/components/utilities/chart_utils.dart';
import 'package:carbon_theme_contract/theme/scheme/color/carbon_color_scheme.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_chart_tokens.dart';
import 'package:carbon_global_raw_tokens/dimension_raw_tokens.dart';
import 'package:material_ui/material_ui.dart';

/// Layout constants for [CarbonSankeyChart].
abstract final class CarbonSankeyChartLayout {
  static const double minNodeHeight = 4.0;
  static const double linkOpacity = 0.40;
  static const double hoveredLinkOpacity = 0.75;
}

sealed class CarbonSankeyHoveredElement {
  Offset get position;
}

class CarbonSankeyHoveredNode extends CarbonSankeyHoveredElement {
  CarbonSankeyHoveredNode({required this.node, required this.position});

  final CarbonSankeyLayoutNode node;
  @override
  final Offset position;
}

class CarbonSankeyHoveredLink extends CarbonSankeyHoveredElement {
  CarbonSankeyHoveredLink({required this.link, required this.position});

  final CarbonSankeyLayoutLink link;
  @override
  final Offset position;
}

class CarbonSankeyLayoutNode {
  CarbonSankeyLayoutNode({
    required this.id,
    required this.label,
    required this.color,
    required this.column,
    required this.value,
  });

  final String id;
  final String label;
  final Color color;
  final int column;
  final double value;

  late Rect rect;
  double currentOutY = 0;
  double currentInY = 0;
}

class CarbonSankeyLayoutLink {
  CarbonSankeyLayoutLink({
    required this.sourceId,
    required this.targetId,
    required this.sourceLabel,
    required this.targetLabel,
    required this.value,
    required this.color,
    required this.path,
  });

  final String sourceId;
  final String targetId;
  final String sourceLabel;
  final String targetLabel;
  final double value;
  final Color color;
  final Path path;
}

class CarbonSankeyComputedLayout {
  CarbonSankeyComputedLayout({
    required this.nodes,
    required this.links,
    required this.totalColumns,
  });

  final List<CarbonSankeyLayoutNode> nodes;
  final List<CarbonSankeyLayoutLink> links;
  final int totalColumns;
}

CarbonSankeyComputedLayout computeSankeyLayout({
  required List<CarbonSankeyNode> nodes,
  required List<CarbonSankeyLink> links,
  required double nodeWidth,
  required double nodePadding,
  required Size canvasSize,
  required List<Color> palette,
}) {
  if (nodes.isEmpty) {
    return CarbonSankeyComputedLayout(nodes: [], links: [], totalColumns: 0);
  }

  final nodeMap = <String, CarbonSankeyNode>{};
  final outgoingMap = <String, List<CarbonSankeyLink>>{};
  final incomingMap = <String, List<CarbonSankeyLink>>{};

  for (final n in nodes) {
    nodeMap[n.id] = n;
    outgoingMap[n.id] = [];
    incomingMap[n.id] = [];
  }

  for (final l in links) {
    if (nodeMap.containsKey(l.sourceId) && nodeMap.containsKey(l.targetId)) {
      outgoingMap[l.sourceId]!.add(l);
      incomingMap[l.targetId]!.add(l);
    }
  }

  final columnMap = <String, int>{};
  for (final n in nodes) {
    if (n.column != null) {
      columnMap[n.id] = n.column!;
    }
  }

  void assignColumns() {
    final visited = <String>{};

    void visit(String id, int depth) {
      if (visited.contains(id)) return;
      visited.add(id);

      final current = columnMap[id] ?? 0;
      if (depth > current && nodeMap[id]?.column == null) {
        columnMap[id] = depth;
      }

      for (final out in outgoingMap[id]!) {
        visit(out.targetId, (columnMap[id] ?? depth) + 1);
      }
      visited.remove(id);
    }

    final rootNodes = nodes.where((n) => incomingMap[n.id]!.isEmpty).toList();
    if (rootNodes.isEmpty && nodes.isNotEmpty) {
      rootNodes.add(nodes.first);
    }

    for (final root in rootNodes) {
      visit(root.id, columnMap[root.id] ?? 0);
    }
    for (final n in nodes) {
      columnMap.putIfAbsent(n.id, () => 0);
    }
  }

  assignColumns();

  final maxCol = columnMap.values.fold<int>(0, math.max);
  final totalColumns = maxCol + 1;

  final layoutNodes = <CarbonSankeyLayoutNode>[];
  final layoutNodeMap = <String, CarbonSankeyLayoutNode>{};

  for (int i = 0; i < nodes.length; i++) {
    final n = nodes[i];
    final outSum = outgoingMap[n.id]!.fold<double>(
      0,
      (sum, l) => sum + l.value,
    );
    final inSum = incomingMap[n.id]!.fold<double>(0, (sum, l) => sum + l.value);
    final val = math.max(outSum, inSum);
    final finalVal = val > 0 ? val : 1.0;

    final ln = CarbonSankeyLayoutNode(
      id: n.id,
      label: n.label,
      color: n.color ?? palette[i % palette.length],
      column: columnMap[n.id] ?? 0,
      value: finalVal,
    );
    layoutNodes.add(ln);
    layoutNodeMap[n.id] = ln;
  }

  const leftMargin = 72.0;
  const rightMargin = 72.0;
  const topMargin = 20.0;
  const bottomMargin = 24.0;

  final chartWidth = math.max(
    100.0,
    canvasSize.width - leftMargin - rightMargin,
  );
  final chartHeight = math.max(
    60.0,
    canvasSize.height - topMargin - bottomMargin,
  );

  final columnGroups = <int, List<CarbonSankeyLayoutNode>>{
    for (int c = 0; c < totalColumns; c++) c: [],
  };
  for (final n in layoutNodes) {
    columnGroups[n.column]!.add(n);
  }

  double maxColumnValueSum = 0;
  for (final group in columnGroups.values) {
    final colVal = group.fold<double>(0, (sum, n) => sum + n.value);
    if (colVal > maxColumnValueSum) {
      maxColumnValueSum = colVal;
    }
  }
  if (maxColumnValueSum <= 0) maxColumnValueSum = 1.0;

  for (int c = 0; c < totalColumns; c++) {
    final group = columnGroups[c]!;
    if (group.isEmpty) continue;

    final colX = totalColumns <= 1
        ? leftMargin + (chartWidth / 2) - (nodeWidth / 2)
        : leftMargin + (c / (totalColumns - 1)) * (chartWidth - nodeWidth);

    final totalGaps = (group.length - 1) * nodePadding;
    final availableHeight = math.max(20.0, chartHeight - totalGaps);
    final scale = availableHeight / maxColumnValueSum;

    double totalRenderedHeight = totalGaps;
    for (final n in group) {
      totalRenderedHeight += math.max(
        CarbonSankeyChartLayout.minNodeHeight,
        n.value * scale,
      );
    }

    double curY =
        topMargin + math.max(0, (chartHeight - totalRenderedHeight) / 2);

    for (final n in group) {
      final h = math.max(
        CarbonSankeyChartLayout.minNodeHeight,
        n.value * scale,
      );
      n.rect = Rect.fromLTWH(colX, curY, nodeWidth, h);
      n.currentInY = curY;
      n.currentOutY = curY;
      curY += h + nodePadding;
    }
  }

  final layoutLinks = <CarbonSankeyLayoutLink>[];
  for (final l in links) {
    final sNode = layoutNodeMap[l.sourceId];
    final tNode = layoutNodeMap[l.targetId];
    if (sNode == null || tNode == null) continue;

    final sThickness = sNode.value > 0
        ? (l.value / sNode.value) * sNode.rect.height
        : 0.0;
    final tThickness = tNode.value > 0
        ? (l.value / tNode.value) * tNode.rect.height
        : 0.0;

    final x0 = sNode.rect.right;
    final y0Top = sNode.currentOutY;
    final y0Bot = y0Top + sThickness;

    final x1 = tNode.rect.left;
    final y1Top = tNode.currentInY;
    final y1Bot = y1Top + tThickness;

    sNode.currentOutY = y0Bot;
    tNode.currentInY = y1Bot;

    final curvature = (x1 - x0) / 2;
    final path = Path()
      ..moveTo(x0, y0Top)
      ..cubicTo(x0 + curvature, y0Top, x1 - curvature, y1Top, x1, y1Top)
      ..lineTo(x1, y1Bot)
      ..cubicTo(x1 - curvature, y1Bot, x0 + curvature, y0Bot, x0, y0Bot)
      ..close();

    layoutLinks.add(
      CarbonSankeyLayoutLink(
        sourceId: l.sourceId,
        targetId: l.targetId,
        sourceLabel: sNode.label,
        targetLabel: tNode.label,
        value: l.value,
        color: l.color ?? sNode.color,
        path: path,
      ),
    );
  }

  return CarbonSankeyComputedLayout(
    nodes: layoutNodes,
    links: layoutLinks,
    totalColumns: totalColumns,
  );
}

class CarbonSankeyChartPainter extends CustomPainter {
  const CarbonSankeyChartPainter({
    required this.layout,
    required this.showLabels,
    required this.showValues,
    required this.chartTokens,
    required this.colorScheme,
    required this.hovered,
  });

  final CarbonSankeyComputedLayout layout;
  final bool showLabels;
  final bool showValues;
  final CarbonChartTokens chartTokens;
  final CarbonColorScheme colorScheme;
  final CarbonSankeyHoveredElement? hovered;

  @override
  void paint(Canvas canvas, Size size) {
    if (layout.nodes.isEmpty) {
      CarbonChartUtils.paintEmptyState(
        canvas,
        Offset.zero & size,
        'No flow data to display',
        colorScheme.contentMuted,
      );
      return;
    }

    _paintLinks(canvas);
    _paintNodes(canvas);

    if (showLabels) {
      _paintLabels(canvas);
    }
  }

  void _paintLinks(Canvas canvas) {
    final hNode = hovered is CarbonSankeyHoveredNode
        ? (hovered as CarbonSankeyHoveredNode).node
        : null;
    final hLink = hovered is CarbonSankeyHoveredLink
        ? (hovered as CarbonSankeyHoveredLink).link
        : null;

    for (final l in layout.links) {
      bool isHighlighted = false;
      bool isDimmed = false;

      if (hLink != null) {
        if (hLink.sourceId == l.sourceId && hLink.targetId == l.targetId) {
          isHighlighted = true;
        } else {
          isDimmed = true;
        }
      } else if (hNode != null) {
        if (l.sourceId == hNode.id || l.targetId == hNode.id) {
          isHighlighted = true;
        } else {
          isDimmed = true;
        }
      }

      double opacity = CarbonSankeyChartLayout.linkOpacity;
      if (isHighlighted) {
        opacity = CarbonSankeyChartLayout.hoveredLinkOpacity;
      } else if (isDimmed) {
        opacity = 0.15;
      }

      final paint = Paint()
        ..color = l.color.withValues(alpha: opacity)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true;

      canvas.drawPath(l.path, paint);

      if (isHighlighted) {
        final borderPaint = Paint()
          ..color = l.color.withValues(alpha: 0.9)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.0;
        canvas.drawPath(l.path, borderPaint);
      }
    }
  }

  void _paintNodes(Canvas canvas) {
    final hNode = hovered is CarbonSankeyHoveredNode
        ? (hovered as CarbonSankeyHoveredNode).node
        : null;

    for (final n in layout.nodes) {
      final isHovered = hNode != null && hNode.id == n.id;

      final fillPaint = Paint()
        ..color = n.color
        ..style = PaintingStyle.fill
        ..isAntiAlias = true;

      final rrect = RRect.fromRectAndRadius(n.rect, const Radius.circular(2));
      canvas.drawRRect(rrect, fillPaint);

      final borderPaint = Paint()
        ..color = isHovered
            ? colorScheme.borderInteractive
            : colorScheme.borderSubtle00
        ..style = PaintingStyle.stroke
        ..strokeWidth = isHovered ? 2.0 : 1.0;

      canvas.drawRRect(rrect, borderPaint);
    }
  }

  void _paintLabels(Canvas canvas) {
    for (final n in layout.nodes) {
      final isFirstCol = n.column == 0;
      final isLastCol = n.column == layout.totalColumns - 1;

      final textSpan = TextSpan(
        children: [
          TextSpan(
            text: n.label,
            style: TextStyle(
              color: chartTokens.colorTitle,
              fontSize: DimensionRawTokens.dimension150,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (showValues)
            TextSpan(
              text: '\n${CarbonChartUtils.formatValue(n.value)}',
              style: TextStyle(
                color: chartTokens.colorLabel,
                fontSize:
                    DimensionRawTokens.dimension150 -
                    DimensionRawTokens.dimensionOutOfSystem25,
                fontWeight: FontWeight.w400,
              ),
            ),
        ],
      );

      final tp = TextPainter(
        text: textSpan,
        textDirection: TextDirection.ltr,
        textAlign: isFirstCol ? TextAlign.right : TextAlign.left,
      )..layout(maxWidth: 80);

      double x;
      if (isFirstCol) {
        x = n.rect.left - tp.width - 8;
        if (x < 4) x = n.rect.right + 8;
      } else if (isLastCol) {
        x = n.rect.right + 8;
      } else {
        x = n.rect.right + 6;
      }

      final y = n.rect.center.dy - (tp.height / 2);
      tp.paint(canvas, Offset(x, y));
    }
  }

  @override
  bool shouldRepaint(covariant CarbonSankeyChartPainter oldDelegate) {
    return oldDelegate.layout != layout ||
        oldDelegate.showLabels != showLabels ||
        oldDelegate.showValues != showValues ||
        oldDelegate.chartTokens != chartTokens ||
        oldDelegate.hovered != hovered;
  }
}
