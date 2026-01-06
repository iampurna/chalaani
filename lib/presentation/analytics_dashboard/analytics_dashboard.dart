import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

import '../../core/dependency_injection.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import '../bloc/analytics/analytics_bloc.dart';
import '../bloc/analytics/analytics_event.dart';
import '../bloc/analytics/analytics_state.dart';
import './widgets/invoice_statistics_widget.dart';
import './widgets/key_metrics_cards_widget.dart';
import './widgets/monthly_earnings_chart_widget.dart';
import './widgets/payment_patterns_chart_widget.dart';
import './widgets/revenue_trends_chart_widget.dart';

class AnalyticsDashboard extends StatelessWidget {
  const AnalyticsDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AnalyticsBloc>()
        ..add(
          LoadAnalytics(
            startDate: DateTime.now().subtract(const Duration(days: 30)),
            endDate: DateTime.now(),
          ),
        ),
      child: const _AnalyticsDashboardView(),
    );
  }
}

class _AnalyticsDashboardView extends StatefulWidget {
  const _AnalyticsDashboardView();

  @override
  State<_AnalyticsDashboardView> createState() =>
      _AnalyticsDashboardViewState();
}

class _AnalyticsDashboardViewState extends State<_AnalyticsDashboardView> {
  String _selectedRange = 'Last 30 Days';
  DateTime _startDate = DateTime.now().subtract(const Duration(days: 30));
  DateTime _endDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: CustomAppBar(
        title: 'Analytics',
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<AnalyticsBloc>().add(
                RefreshAnalytics(startDate: _startDate, endDate: _endDate),
              );
            },
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: BlocConsumer<AnalyticsBloc, AnalyticsState>(
        listener: (context, state) {
          if (state is AnalyticsError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    const Icon(Icons.error, color: Colors.white),
                    SizedBox(width: 2.w),
                    Expanded(child: Text(state.message)),
                  ],
                ),
                backgroundColor: theme.colorScheme.error,
                action: state.canRetry && state.onRetry != null
                    ? SnackBarAction(
                        label: 'Retry',
                        textColor: Colors.white,
                        onPressed: state.onRetry!,
                      )
                    : null,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is AnalyticsLoading) {
            return _buildLoadingState();
          }

          if (state is AnalyticsError) {
            return _buildErrorState(context, state);
          }

          if (state is AnalyticsLoaded) {
            return RefreshIndicator(
              onRefresh: () async {
                context.read<AnalyticsBloc>().add(
                  RefreshAnalytics(startDate: _startDate, endDate: _endDate),
                );
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 2.h),
                    _buildDateRangeSelector(context),
                    SizedBox(height: 2.h),
                    KeyMetricsCardsWidget(analytics: state.analytics),
                    SizedBox(height: 2.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: RevenueTrendsChartWidget(
                        revenueTrends: state.analytics.revenueTrends,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: MonthlyEarningsChartWidget(
                        monthlyEarnings: state.analytics.monthlyEarnings,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: PaymentPatternsChartWidget(
                        paymentPatterns: state.analytics.paymentPatterns,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: InvoiceStatisticsWidget(
                        topClients: state.analytics.topClients,
                        popularServices: state.analytics.popularServices,
                        seasonalTrends: state.analytics.seasonalTrends,
                      ),
                    ),
                    SizedBox(height: 10.h),
                  ],
                ),
              ),
            );
          }

          return _buildEmptyState(context);
        },
      ),
      bottomNavigationBar: CustomBottomBar(
        currentRoute: '/analytics-dashboard',
        onNavigate: (route) {
          Navigator.pushReplacementNamed(context, route);
        },
      ),
    );
  }

  Widget _buildDateRangeSelector(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(3.w),
          child: Row(
            children: [
              Icon(
                Icons.date_range,
                color: theme.colorScheme.primary,
                size: 20,
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedRange,
                    isExpanded: true,
                    items:
                        [
                          'Last 30 Days',
                          'Last 3 Months',
                          'Last 6 Months',
                          'Last Year',
                        ].map((range) {
                          return DropdownMenuItem(
                            value: range,
                            child: Text(
                              range,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          );
                        }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _selectedRange = value;
                          _updateDateRange(value);
                        });
                        context.read<AnalyticsBloc>().add(
                          ChangeDateRange(
                            startDate: _startDate,
                            endDate: _endDate,
                          ),
                        );
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _updateDateRange(String range) {
    _endDate = DateTime.now();
    switch (range) {
      case 'Last 30 Days':
        _startDate = _endDate.subtract(const Duration(days: 30));
        break;
      case 'Last 3 Months':
        _startDate = DateTime(_endDate.year, _endDate.month - 3, _endDate.day);
        break;
      case 'Last 6 Months':
        _startDate = DateTime(_endDate.year, _endDate.month - 6, _endDate.day);
        break;
      case 'Last Year':
        _startDate = DateTime(_endDate.year - 1, _endDate.month, _endDate.day);
        break;
    }
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),
          SizedBox(height: 2.h),
          Text(
            'Loading analytics...',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, AnalyticsError state) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: theme.colorScheme.error),
            SizedBox(height: 2.h),
            Text(
              'Failed to Load Analytics',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              state.message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            if (state.canRetry && state.onRetry != null) ...[
              SizedBox(height: 3.h),
              ElevatedButton.icon(
                onPressed: state.onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.analytics_outlined,
              size: 64,
              color: theme.colorScheme.outline,
            ),
            SizedBox(height: 2.h),
            Text(
              'No Analytics Data',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              'Create some invoices to see your analytics',
              textAlign: TextAlign.center,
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
