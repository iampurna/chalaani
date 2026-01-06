import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class PaymentPatternsChartWidget extends StatefulWidget {
  final Map<String, double> paymentPatterns;

  const PaymentPatternsChartWidget({super.key, required this.paymentPatterns});

  @override
  State<PaymentPatternsChartWidget> createState() =>
      _PaymentPatternsChartWidgetState();
}

class _PaymentPatternsChartWidgetState
    extends State<PaymentPatternsChartWidget> {
  int touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final filteredPatterns = Map<String, double>.from(widget.paymentPatterns)
      ..removeWhere((key, value) => value == 0.0);

    if (filteredPatterns.isEmpty) {
      return _buildEmptyState(context);
    }

    final total = filteredPatterns.values.fold<double>(
      0.0,
      (sum, value) => sum + value,
    );

    return Card(
      child: Padding(
        padding: EdgeInsets.all(4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.pie_chart, color: Colors.orange, size: 24),
                SizedBox(width: 2.w),
                Text(
                  'Payment Patterns',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 3.h),
            SizedBox(
              height: 25.h,
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: PieChart(
                      PieChartData(
                        pieTouchData: PieTouchData(
                          touchCallback: (event, response) {
                            setState(() {
                              if (response?.touchedSection != null) {
                                touchedIndex = response!
                                    .touchedSection!
                                    .touchedSectionIndex;
                              } else {
                                touchedIndex = -1;
                              }
                            });
                          },
                        ),
                        sectionsSpace: 2,
                        centerSpaceRadius: 40,
                        sections: _buildSections(
                          filteredPatterns,
                          total,
                          colorScheme,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Expanded(
                    flex: 1,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: _buildLegend(filteredPatterns, total, theme),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<PieChartSectionData> _buildSections(
    Map<String, double> patterns,
    double total,
    ColorScheme colorScheme,
  ) {
    final colors = {
      'paid': Colors.green,
      'sent': Colors.orange,
      'overdue': Colors.red,
      'draft': Colors.grey,
    };

    return patterns.entries.toList().asMap().entries.map((entry) {
      final index = entry.key;
      final item = entry.value;
      final isTouched = index == touchedIndex;
      final percentage = (item.value / total * 100);

      return PieChartSectionData(
        color: colors[item.key] ?? Colors.blue,
        value: item.value,
        title: isTouched ? '${percentage.toStringAsFixed(1)}%' : '',
        radius: isTouched ? 60.0 : 50.0,
        titleStyle: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();
  }

  List<Widget> _buildLegend(
    Map<String, double> patterns,
    double total,
    ThemeData theme,
  ) {
    final colors = {
      'paid': Colors.green,
      'sent': Colors.orange,
      'overdue': Colors.red,
      'draft': Colors.grey,
    };

    final labels = {
      'paid': 'Paid',
      'sent': 'Sent',
      'overdue': 'Overdue',
      'draft': 'Draft',
    };

    return patterns.entries.map((entry) {
      final percentage = (entry.value / total * 100).toStringAsFixed(1);
      return Padding(
        padding: EdgeInsets.only(bottom: 1.h),
        child: Row(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: colors[entry.key],
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: 2.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    labels[entry.key] ?? entry.key,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '$percentage%',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  Widget _buildEmptyState(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: EdgeInsets.all(4.w),
        child: Column(
          children: [
            Icon(Icons.pie_chart, size: 48, color: theme.colorScheme.outline),
            SizedBox(height: 2.h),
            Text(
              'No payment pattern data',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
