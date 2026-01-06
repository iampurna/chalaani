import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';
import './settings_item_widget.dart';
import './settings_section_widget.dart';

/// Data management section with backup, export, and clear data options
class DataManagementSectionWidget extends StatelessWidget {
  final VoidCallback onBackup;
  final VoidCallback onRestore;
  final VoidCallback onExport;
  final VoidCallback onClearData;

  const DataManagementSectionWidget({
    super.key,
    required this.onBackup,
    required this.onRestore,
    required this.onExport,
    required this.onClearData,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SettingsSectionWidget(
      title: 'DATA MANAGEMENT',
      children: [
        SettingsItemWidget(
          iconName: 'backup',
          title: 'Backup Data',
          subtitle: 'Create encrypted backup',
          trailing: CustomIconWidget(
            iconName: 'chevron_right',
            color: theme.colorScheme.onSurfaceVariant,
            size: 20,
          ),
          onTap: onBackup,
        ),
        SettingsItemWidget(
          iconName: 'restore',
          title: 'Restore Data',
          subtitle: 'Restore from backup',
          trailing: CustomIconWidget(
            iconName: 'chevron_right',
            color: theme.colorScheme.onSurfaceVariant,
            size: 20,
          ),
          onTap: onRestore,
        ),
        SettingsItemWidget(
          iconName: 'file_download',
          title: 'Export Data',
          subtitle: 'Export as CSV or JSON',
          trailing: CustomIconWidget(
            iconName: 'chevron_right',
            color: theme.colorScheme.onSurfaceVariant,
            size: 20,
          ),
          onTap: onExport,
        ),
        SettingsItemWidget(
          iconName: 'delete_forever',
          title: 'Clear All Data',
          subtitle: 'Permanently delete all data',
          trailing: CustomIconWidget(
            iconName: 'chevron_right',
            color: theme.colorScheme.error,
            size: 20,
          ),
          onTap: onClearData,
          showDivider: false,
        ),
      ],
    );
  }
}
