import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ClientDetailModalWidget extends StatelessWidget {
  final Map<String, dynamic> client;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onNewInvoice;

  const ClientDetailModalWidget({
    super.key,
    required this.client,
    required this.onEdit,
    required this.onDelete,
    required this.onNewInvoice,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final name = client['name'] as String;
    final company = client['company'] as String;
    final email = client['email'] as String;
    final phone = client['phone'] as String;
    final address = client['address'] as String;
    final totalBilled = client['totalBilled'] as double;
    final currency = client['currency'] as String;
    final invoiceCount = client['invoiceCount'] as int;
    final lastInvoiceDate = client['lastInvoiceDate'] as DateTime;
    final status = client['status'] as String;
    final avatar = client['avatar'] as String;
    final semanticLabel = client['semanticLabel'] as String;
    final addedDate = client['addedDate'] as DateTime;

    return Container(
      height: 85.h,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: theme.colorScheme.outline.withValues(alpha: 0.2),
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: CustomIconWidget(
                    iconName: 'close',
                    color: theme.colorScheme.onSurface,
                    size: 24,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
                SizedBox(width: 2.w),
                Expanded(
                  child: Text(
                    'Client Details',
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                IconButton(
                  icon: CustomIconWidget(
                    iconName: 'edit',
                    color: theme.colorScheme.primary,
                    size: 24,
                  ),
                  onPressed: onEdit,
                ),
                IconButton(
                  icon: CustomIconWidget(
                    iconName: 'delete',
                    color: theme.colorScheme.error,
                    size: 24,
                  ),
                  onPressed: onDelete,
                ),
              ],
            ),
          ),

          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Client header
                  Row(
                    children: [
                      Container(
                        width: 20.w,
                        height: 20.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: status == 'overdue'
                                ? theme.colorScheme.error
                                : theme.colorScheme.outline.withValues(
                                    alpha: 0.3,
                                  ),
                            width: 2,
                          ),
                        ),
                        child: ClipOval(
                          child: CustomImageWidget(
                            imageUrl: avatar,
                            width: 20.w,
                            height: 20.w,
                            fit: BoxFit.cover,
                            semanticLabel: semanticLabel,
                          ),
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (company.isNotEmpty) ...[
                              SizedBox(height: 0.5.h),
                              Text(
                                company,
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                            SizedBox(height: 1.h),
                            if (status == 'overdue')
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 3.w,
                                  vertical: 0.5.h,
                                ),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.error.withValues(
                                    alpha: 0.1,
                                  ),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  'Has Overdue Invoices',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: theme.colorScheme.error,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 3.h),

                  // Statistics cards
                  Row(
                    children: [
                      Expanded(
                        child: _buildStatCard(
                          context,
                          'Total Billed',
                          '$currency${totalBilled.toStringAsFixed(2)}',
                          Icons.attach_money,
                          theme.colorScheme.primary,
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: _buildStatCard(
                          context,
                          'Invoices',
                          invoiceCount.toString(),
                          Icons.receipt_long,
                          theme.colorScheme.secondary,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 3.h),

                  // Contact information
                  Text(
                    'Contact Information',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  _buildInfoRow(context, Icons.email_outlined, 'Email', email),
                  if (phone.isNotEmpty) ...[
                    SizedBox(height: 1.5.h),
                    _buildInfoRow(
                      context,
                      Icons.phone_outlined,
                      'Phone',
                      phone,
                    ),
                  ],
                  if (address.isNotEmpty) ...[
                    SizedBox(height: 1.5.h),
                    _buildInfoRow(
                      context,
                      Icons.location_on_outlined,
                      'Address',
                      address,
                    ),
                  ],
                  SizedBox(height: 3.h),

                  // Additional information
                  Text(
                    'Additional Information',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  _buildInfoRow(
                    context,
                    Icons.calendar_today_outlined,
                    'Last Invoice',
                    DateFormat('MMM dd, yyyy').format(lastInvoiceDate),
                  ),
                  SizedBox(height: 1.5.h),
                  _buildInfoRow(
                    context,
                    Icons.person_add_outlined,
                    'Client Since',
                    DateFormat('MMM dd, yyyy').format(addedDate),
                  ),
                  SizedBox(height: 3.h),

                  // Action buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            Navigator.pop(context);
                            // Navigate to invoice history
                          },
                          icon: CustomIconWidget(
                            iconName: 'history',
                            color: theme.colorScheme.primary,
                            size: 20,
                          ),
                          label: const Text('View Invoices'),
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: onNewInvoice,
                          icon: CustomIconWidget(
                            iconName: 'add',
                            color: theme.colorScheme.onPrimary,
                            size: 20,
                          ),
                          label: const Text('New Invoice'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    final theme = Theme.of(context);
    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomIconWidget(
            iconName: icon
                .toString()
                .split('.')
                .last
                .replaceAll('IconData(U+', '')
                .replaceAll(')', ''),
            color: color,
            size: 24,
          ),
          SizedBox(height: 1.h),
          Text(
            value,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 0.5.h),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomIconWidget(
          iconName: icon
              .toString()
              .split('.')
              .last
              .replaceAll('IconData(U+', '')
              .replaceAll(')', ''),
          color: theme.colorScheme.onSurfaceVariant,
          size: 20,
        ),
        SizedBox(width: 3.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              SizedBox(height: 0.5.h),
              Text(
                value,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
