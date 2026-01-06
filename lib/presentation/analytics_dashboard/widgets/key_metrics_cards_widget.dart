import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../domain/entities/analytics_entity.dart';

class KeyMetricsCardsWidget extends StatelessWidget {
  final AnalyticsEntity analytics;

  const KeyMetricsCardsWidget({super.key, required this.analytics});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      height: 15.h,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        children: [
          _buildMetricCard(
            context,
            'Total Revenue',
            '\$${analytics.totalRevenue.toStringAsFixed(2)}',
            Icons.attach_money,
            Colors.green,
          ),
          SizedBox(width: 3.w),
          _buildMetricCard(
            context,
            'Avg Invoice',
            '\$${analytics.averageInvoiceValue.toStringAsFixed(2)}',
            Icons.receipt,
            Colors.blue,
          ),
          SizedBox(width: 3.w),
          _buildMetricCard(
            context,
            'Conversion Rate',
            '${analytics.conversionRate.toStringAsFixed(1)}%',
            Icons.trending_up,
            Colors.purple,
          ),
          SizedBox(width: 3.w),
          _buildMetricCard(
            context,
            'Client Growth',
            analytics.clientGrowth >= 0
                ? '+${analytics.clientGrowth}'
                : '${analytics.clientGrowth}',
            Icons.people,
            analytics.clientGrowth >= 0 ? Colors.green : Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    final theme = Theme.of(context);

    return Card(
      child: Container(
        width: 40.w,
        padding: EdgeInsets.all(3.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, color: color, size: 24),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onSurface,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 0.5.h),
                Text(
                  title,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
