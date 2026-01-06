import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../domain/entities/client_entity.dart';
import '../../../widgets/custom_image_widget.dart';

class ClientListItemWidget extends StatelessWidget {
  final ClientEntity client;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const ClientListItemWidget({
    super.key,
    required this.client,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: EdgeInsets.only(bottom: 2.h),
      child: ListTile(
        leading: CircleAvatar(
          child: CustomImageWidget(
            imageUrl: client.avatar,
            width: 40,
            height: 40,
            fit: BoxFit.cover,
            semanticLabel: client.semanticLabel,
          ),
        ),
        title: Text(client.name),
        subtitle: Text(
          client.company.isNotEmpty ? client.company : client.email,
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${client.currency}${client.totalBilled.toStringAsFixed(2)}',
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              '${client.invoiceCount} invoices',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}
