import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../domain/entities/invoice_entity.dart';
import '../../../widgets/custom_image_widget.dart';

class RecentInvoicesListWidget extends StatelessWidget {
  final List<InvoiceEntity> invoices;
  final Function(InvoiceEntity) onInvoiceTap;
  final Function(InvoiceEntity) onDelete;

  const RecentInvoicesListWidget({
    super.key,
    required this.invoices,
    required this.onInvoiceTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      itemCount: invoices.length,
      itemBuilder: (context, index) {
        final invoice = invoices[index];
        return Card(
          margin: EdgeInsets.only(bottom: 2.h),
          child: ListTile(
            leading: CircleAvatar(
              child: CustomImageWidget(
                imageUrl: invoice.clientAvatar,
                width: 40,
                height: 40,
                fit: BoxFit.cover,
                semanticLabel: invoice.semanticLabel,
              ),
            ),
            title: Text(invoice.clientName),
            subtitle: Text(invoice.invoiceNumber),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '\$${invoice.amount.toStringAsFixed(2)}',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 2.w,
                    vertical: 0.5.h,
                  ),
                  decoration: BoxDecoration(
                    color: _getStatusColor(invoice.status, theme),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    invoice.status.toUpperCase(),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            onTap: () => onInvoiceTap(invoice),
          ),
        );
      },
    );
  }

  Color _getStatusColor(String status, ThemeData theme) {
    switch (status.toLowerCase()) {
      case 'paid':
        return Colors.green;
      case 'sent':
        return Colors.blue;
      case 'overdue':
        return Colors.red;
      case 'draft':
        return Colors.grey;
      default:
        return theme.colorScheme.primary;
    }
  }
}
