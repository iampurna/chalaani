import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

/// Widget for displaying invoice totals
class TotalSummaryWidget extends StatelessWidget {
  final double subtotal;
  final double taxAmount;
  final double total;
  final String currency;

  const TotalSummaryWidget({
    super.key,
    required this.subtotal,
    required this.taxAmount,
    required this.total,
    required this.currency,
  });

  String _getCurrencySymbol(String currency) {
    switch (currency) {
      case 'USD':
        return '\$';
      case 'EUR':
        return '€';
      case 'NPR':
        return '₨';
      case 'INR':
        return '₹';
      case 'JPY':
        return '¥';
      case 'GBP':
        return '£';
      default:
        return '\$';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final symbol = _getCurrencySymbol(currency);

    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.primary.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          _buildRow(
            context,
            'Subtotal',
            '$symbol${subtotal.toStringAsFixed(2)}',
            false,
          ),
          taxAmount > 0
              ? Column(
                  children: [
                    SizedBox(height: 1.h),
                    _buildRow(
                      context,
                      'Tax',
                      '$symbol${taxAmount.toStringAsFixed(2)}',
                      false,
                    ),
                  ],
                )
              : const SizedBox.shrink(),
          SizedBox(height: 1.h),
          Divider(
            color: theme.colorScheme.outline.withValues(alpha: 0.2),
            thickness: 1,
          ),
          SizedBox(height: 1.h),
          _buildRow(
            context,
            'Total',
            '$symbol${total.toStringAsFixed(2)}',
            true,
          ),
        ],
      ),
    );
  }

  Widget _buildRow(
    BuildContext context,
    String label,
    String value,
    bool isTotal,
  ) {
    final theme = Theme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isTotal
              ? theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                )
              : theme.textTheme.bodyLarge,
        ),
        Text(
          value,
          style: isTotal
              ? theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.primary,
                )
              : theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
        ),
      ],
    );
  }
}
