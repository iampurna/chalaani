import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../domain/entities/analytics_entity.dart';

class InvoiceStatisticsWidget extends StatefulWidget {
  final List<TopClientEntity> topClients;
  final List<PopularServiceEntity> popularServices;
  final Map<String, double> seasonalTrends;

  const InvoiceStatisticsWidget({
    super.key,
    required this.topClients,
    required this.popularServices,
    required this.seasonalTrends,
  });

  @override
  State<InvoiceStatisticsWidget> createState() =>
      _InvoiceStatisticsWidgetState();
}

class _InvoiceStatisticsWidgetState extends State<InvoiceStatisticsWidget> {
  String? expandedSection;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: EdgeInsets.all(4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.analytics,
                  color: theme.colorScheme.primary,
                  size: 24,
                ),
                SizedBox(width: 2.w),
                Text(
                  'Invoice Statistics',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 2.h),
            _buildExpandableSection(
              context,
              'topClients',
              'Top Performing Clients',
              Icons.star,
              _buildTopClients(context),
            ),
            Divider(height: 3.h),
            _buildExpandableSection(
              context,
              'popularServices',
              'Most Popular Services',
              Icons.work,
              _buildPopularServices(context),
            ),
            Divider(height: 3.h),
            _buildExpandableSection(
              context,
              'seasonalTrends',
              'Seasonal Trends',
              Icons.calendar_today,
              _buildSeasonalTrends(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpandableSection(
    BuildContext context,
    String sectionKey,
    String title,
    IconData icon,
    Widget content,
  ) {
    final theme = Theme.of(context);
    final isExpanded = expandedSection == sectionKey;

    return Column(
      children: [
        InkWell(
          onTap: () {
            setState(() {
              expandedSection = isExpanded ? null : sectionKey;
            });
          },
          child: Row(
            children: [
              Icon(icon, size: 20, color: theme.colorScheme.primary),
              SizedBox(width: 2.w),
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(
                isExpanded ? Icons.expand_less : Icons.expand_more,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
        if (isExpanded) ...[SizedBox(height: 2.h), content],
      ],
    );
  }

  Widget _buildTopClients(BuildContext context) {
    final theme = Theme.of(context);

    if (widget.topClients.isEmpty) {
      return Text(
        'No client data available',
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      );
    }

    return Column(
      children: widget.topClients.map((client) {
        return Padding(
          padding: EdgeInsets.only(bottom: 1.h),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      client.clientName,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      '${client.invoiceCount} invoices',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '\$${client.totalAmount.toStringAsFixed(2)}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPopularServices(BuildContext context) {
    final theme = Theme.of(context);

    if (widget.popularServices.isEmpty) {
      return Text(
        'No service data available',
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      );
    }

    return Column(
      children: widget.popularServices.map((service) {
        return Padding(
          padding: EdgeInsets.only(bottom: 1.h),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service.serviceName,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      '${service.count} times',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '\$${service.totalRevenue.toStringAsFixed(2)}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSeasonalTrends(BuildContext context) {
    final theme = Theme.of(context);

    if (widget.seasonalTrends.isEmpty) {
      return Text(
        'No seasonal data available',
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      );
    }

    final sortedTrends = widget.seasonalTrends.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Column(
      children: sortedTrends.map((trend) {
        return Padding(
          padding: EdgeInsets.only(bottom: 1.h),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  trend.key,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                '\$${trend.value.toStringAsFixed(2)}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
