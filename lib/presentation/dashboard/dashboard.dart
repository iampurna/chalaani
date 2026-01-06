import 'package:chalaani/presentation/bloc/invoice/invoice_bloc.dart';
import 'package:chalaani/presentation/bloc/invoice/invoice_event.dart';
import 'package:chalaani/presentation/bloc/invoice/invoice_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';
import 'package:shimmer/shimmer.dart';

import '../../core/dependency_injection.dart';
import '../../domain/entities/invoice_entity.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import './widgets/empty_state_widget.dart';
import './widgets/greeting_header_widget.dart';
import './widgets/recent_invoices_list_widget.dart';
import './widgets/statistics_cards_widget.dart';
import './widgets/invoice_filter_modal_widget.dart';

/// Dashboard screen providing comprehensive invoice overview and quick access to core functions
class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<InvoiceBloc>()..add(const LoadInvoices()),
      child: const _DashboardView(),
    );
  }
}

class _DashboardView extends StatefulWidget {
  const _DashboardView();

  @override
  State<_DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<_DashboardView>
    with SingleTickerProviderStateMixin {
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      GlobalKey<RefreshIndicatorState>();
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  bool _isFiltered = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: CustomAppBar(
        title: 'Dashboard',
        actions: [
          if (_isFiltered)
            IconButton(
              icon: const Icon(Icons.filter_alt_off),
              onPressed: _clearFilters,
              tooltip: 'Clear Filters',
            ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterModal,
            tooltip: 'Filter Invoices',
          ),
        ],
      ),
      body: BlocConsumer<InvoiceBloc, InvoiceState>(
        listener: (context, state) {
          if (state is InvoiceOperationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    const Icon(Icons.check_circle, color: Colors.white),
                    SizedBox(width: 2.w),
                    Expanded(child: Text(state.message)),
                  ],
                ),
                behavior: SnackBarBehavior.floating,
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
            );
          } else if (state is InvoiceError) {
            _showErrorDialog(context, state);
          }
        },
        builder: (context, state) {
          if (state is InvoiceLoading) {
            return _buildLoadingSkeleton(theme);
          }

          if (state is InvoiceError) {
            return _buildErrorState(context, state);
          }

          if (state is InvoiceLoaded) {
            final invoices = state.invoices;
            final statistics = state.statistics;

            if (invoices.isEmpty) {
              return FadeTransition(
                opacity: _fadeAnimation,
                child: EmptyStateWidget(onCreateInvoice: _handleCreateInvoice),
              );
            }

            return RefreshIndicator(
              key: _refreshIndicatorKey,
              onRefresh: _handleRefresh,
              color: theme.primaryColor,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GreetingHeaderWidget(
                        businessName: 'Chalaani Invoice Maker',
                        currentDate: DateTime.now(),
                      ),
                      SizedBox(height: 2.h),
                      if (statistics != null)
                        StatisticsCardsWidget(
                          statistics: statistics,
                          onTap: _handleStatisticsTap,
                        ),
                      SizedBox(height: 3.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Recent Invoices',
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushNamed(context, '/invoice-list');
                              },
                              child: const Text('View All'),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 1.h),
                      RecentInvoicesListWidget(
                        invoices: invoices.take(5).toList(),
                        onInvoiceTap: _handleInvoiceTap,
                        onDelete: _handleDeleteInvoice,
                      ),
                      SizedBox(height: 10.h),
                    ],
                  ),
                ),
              ),
            );
          }

          return const Center(child: Text('Something went wrong'));
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _handleCreateInvoice,
        icon: const Icon(Icons.add),
        label: const Text('New Invoice'),
        elevation: 4.0,
      ),
      bottomNavigationBar: CustomBottomBar(
        currentRoute: '/dashboard',
        onNavigate: (route) => Navigator.pushNamed(context, route),
      ),
    );
  }

  Widget _buildLoadingSkeleton(ThemeData theme) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 2.h),
          Shimmer.fromColors(
            baseColor: theme.brightness == Brightness.dark
                ? Colors.grey[800]!
                : Colors.grey[300]!,
            highlightColor: theme.brightness == Brightness.dark
                ? Colors.grey[700]!
                : Colors.grey[100]!,
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: Container(
                    height: 8.h,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                  ),
                ),
                SizedBox(height: 2.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 12.h,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Container(
                          height: 12.h,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 3.h),
                ...List.generate(
                  3,
                  (index) => Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 4.w,
                      vertical: 1.h,
                    ),
                    child: Container(
                      height: 10.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, InvoiceError state) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 20.w,
              color: Theme.of(context).colorScheme.error,
            ),
            SizedBox(height: 2.h),
            Text(
              'Oops! Something went wrong',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 1.h),
            Text(
              state.message,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 3.h),
            if (state.canRetry && state.onRetry != null)
              ElevatedButton.icon(
                onPressed: state.onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Try Again'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8.w,
                    vertical: 1.5.h,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _showErrorDialog(BuildContext context, InvoiceError state) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
        ),
        title: Row(
          children: [
            Icon(
              Icons.error_outline,
              color: Theme.of(context).colorScheme.error,
            ),
            SizedBox(width: 2.w),
            const Text('Error'),
          ],
        ),
        content: Text(state.message),
        actions: [
          if (state.canRetry && state.onRetry != null)
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                state.onRetry!();
              },
              child: const Text('Retry'),
            ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  Future<void> _handleRefresh() async {
    HapticFeedback.lightImpact();
    context.read<InvoiceBloc>().add(const LoadInvoices());
    await Future.delayed(const Duration(milliseconds: 500));
  }

  void _handleInvoiceTap(InvoiceEntity invoice) {
    HapticFeedback.lightImpact();
    Navigator.pushNamed(context, '/invoice-preview', arguments: invoice);
  }

  void _handleDeleteInvoice(InvoiceEntity invoice) {
    HapticFeedback.heavyImpact();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Invoice'),
        content: Text(
          'Are you sure you want to delete invoice ${invoice.invoiceNumber}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<InvoiceBloc>().add(DeleteInvoice(invoice.id));
              Navigator.pop(dialogContext);
            },
            child: Text(
              'Delete',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ],
      ),
    );
  }

  void _handleCreateInvoice() {
    HapticFeedback.mediumImpact();
    Navigator.pushNamed(context, '/create-invoice');
  }

  void _showFilterModal() {
    HapticFeedback.lightImpact();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => InvoiceFilterModalWidget(
        onApplyFilters:
            ({
              DateTime? startDate,
              DateTime? endDate,
              List<String>? statuses,
              double? minAmount,
              double? maxAmount,
            }) {
              setState(() => _isFiltered = true);
              context.read<InvoiceBloc>().add(
                FilterInvoices(
                  startDate: startDate,
                  endDate: endDate,
                  statuses: statuses,
                  minAmount: minAmount,
                  maxAmount: maxAmount,
                ),
              );
            },
      ),
    );
  }

  void _clearFilters() {
    HapticFeedback.lightImpact();
    setState(() => _isFiltered = false);
    context.read<InvoiceBloc>().add(const LoadInvoices());
  }

  void _handleSearch() {
    HapticFeedback.lightImpact();
  }

  void _handleStatisticsTap(String type) {
    HapticFeedback.lightImpact();
  }
}
