import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';
import './settings_item_widget.dart';
import './settings_section_widget.dart';

/// About section with app version, developer info, and support
class AboutSectionWidget extends StatelessWidget {
  final String appVersion;
  final VoidCallback onSupport;
  final VoidCallback onCheckUpdate;

  const AboutSectionWidget({
    super.key,
    required this.appVersion,
    required this.onSupport,
    required this.onCheckUpdate,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SettingsSectionWidget(
      title: 'ABOUT',
      children: [
        SettingsItemWidget(
          iconName: 'info',
          title: 'App Version',
          subtitle: appVersion,
          trailing: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'Latest',
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          onTap: onCheckUpdate,
        ),
        SettingsItemWidget(
          iconName: 'support_agent',
          title: 'Support',
          subtitle: 'Get help and contact us',
          trailing: CustomIconWidget(
            iconName: 'chevron_right',
            color: theme.colorScheme.onSurfaceVariant,
            size: 20,
          ),
          onTap: onSupport,
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                'Chalaani Invoice Maker',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Made with ❤️ for freelancers',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
