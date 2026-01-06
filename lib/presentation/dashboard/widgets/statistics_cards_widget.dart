import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class StatisticsCardsWidget extends StatelessWidget {
  final Map<String, dynamic> statistics;
  final Function(String) onTap;

  const StatisticsCardsWidget({
    super.key,
    required this.statistics,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  context,
                  'Total Invoices',
                  statistics['totalInvoices'].toString(),
                  Icons.description,
                  theme.colorScheme.primary,
                  'total',
                ),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: _buildStatCard(
                  context,
                  'Pending',
                  '\$${statistics['pendingAmount'].toStringAsFixed(2)}',
                  Icons.pending,
                  Colors.orange,
                  'pending',
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          _buildStatCard(
            context,
            'Monthly Earnings',
            '\$${statistics['monthlyEarnings'].toStringAsFixed(2)}',
            Icons.trending_up,
            Colors.green,
            'monthly',
            isWide: true,
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color,
    String type, {
    bool isWide = false,
  }) {
    final theme = Theme.of(context);

    return Card(
      child: InkWell(
        onTap: () => onTap(type),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(3.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, color: color, size: 24),
                  const Spacer(),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
              SizedBox(height: 1.h),
              Text(
                value,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              SizedBox(height: 0.5.h),
              Text(
                title,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
