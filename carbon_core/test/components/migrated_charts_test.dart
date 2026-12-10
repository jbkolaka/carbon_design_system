import 'package:carbon_core/components/bar_chart/carbon_bar_chart.dart';
import 'package:carbon_core/components/bubble_chart/carbon_bubble_chart.dart';
import 'package:carbon_core/components/line_chart/carbon_line_chart.dart';
import 'package:carbon_core/components/sankey_chart/carbon_sankey_chart.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/testable_widget_helper.dart';

void main() {
  testWidgets('CarbonBarChart renders title, legend, and toggles series', (
    tester,
  ) async {
    await tester.pumpWidget(
      testableWidget(
        CarbonBarChart(
          title: 'Quarterly Sales',
          xAxisLabel: 'Quarter',
          yAxisLabel: 'Revenue',
          series: const [
            CarbonBarChartSeries(
              name: 'North',
              items: [
                CarbonBarChartItem(category: 'Q1', value: 100),
                CarbonBarChartItem(category: 'Q2', value: 140),
              ],
            ),
            CarbonBarChartSeries(
              name: 'South',
              items: [
                CarbonBarChartItem(category: 'Q1', value: 80),
                CarbonBarChartItem(category: 'Q2', value: 120),
              ],
            ),
          ],
        ),
      ),
    );

    expect(find.text('Quarterly Sales'), findsOneWidget);
    expect(find.text('North'), findsOneWidget);
    expect(find.text('South'), findsOneWidget);
    await tester.tap(find.text('North'));
    await tester.pump();
  });

  testWidgets('CarbonBubbleChart renders title and legend', (tester) async {
    await tester.pumpWidget(
      testableWidget(
        const CarbonBubbleChart(
          title: 'Cluster Distribution',
          series: [
            CarbonBubbleChartSeries(
              name: 'Region A',
              points: [
                CarbonBubbleChartPoint(x: 10, y: 20, value: 30, label: 'Alpha'),
                CarbonBubbleChartPoint(x: 25, y: 40, value: 60),
              ],
            ),
          ],
        ),
      ),
    );

    expect(find.text('Cluster Distribution'), findsOneWidget);
    expect(find.text('Region A'), findsOneWidget);
  });

  testWidgets('CarbonLineChart renders stacked smooth variant', (tester) async {
    await tester.pumpWidget(
      testableWidget(
        const CarbonLineChart(
          title: 'Latency Trend',
          variant: CarbonLineChartVariant.stacked,
          curveSmooth: true,
          series: [
            CarbonLineChartSeries(
              name: 'API',
              points: [
                CarbonLineChartPoint(x: 0, y: 12),
                CarbonLineChartPoint(x: 1, y: 18),
                CarbonLineChartPoint(x: 2, y: 15),
              ],
            ),
            CarbonLineChartSeries(
              name: 'DB',
              points: [
                CarbonLineChartPoint(x: 0, y: 8),
                CarbonLineChartPoint(x: 1, y: 11),
                CarbonLineChartPoint(x: 2, y: 9),
              ],
            ),
          ],
        ),
      ),
    );

    expect(find.text('Latency Trend'), findsOneWidget);
    expect(find.text('API'), findsOneWidget);
    expect(find.text('DB'), findsOneWidget);
  });

  testWidgets('CarbonSankeyChart.fromFlows renders title and legend', (
    tester,
  ) async {
    await tester.pumpWidget(
      testableWidget(
        CarbonSankeyChart.fromFlows(
          title: 'Energy Flow',
          showLegend: true,
          flows: const [
            CarbonSankeyFlow(source: 'Solar', target: 'Grid', value: 40),
            CarbonSankeyFlow(source: 'Wind', target: 'Grid', value: 30),
            CarbonSankeyFlow(source: 'Grid', target: 'Homes', value: 70),
          ],
        ),
      ),
    );

    expect(find.text('Energy Flow'), findsOneWidget);
    expect(find.text('Solar'), findsOneWidget);
    expect(find.text('Homes'), findsOneWidget);
  });
}
