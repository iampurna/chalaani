import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';
import './settings_item_widget.dart';
import './settings_section_widget.dart';

/// Privacy section with policy and data handling information
class PrivacySectionWidget extends StatelessWidget {
  final VoidCallback onPrivacyPolicy;

  const PrivacySectionWidget({super.key, required this.onPrivacyPolicy});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SettingsSectionWidget(
      title: 'PRIVACY',
      children: [
        SettingsItemWidget(
          iconName: 'privacy_tip',
          title: 'Privacy Policy',
          subtitle: 'View our privacy policy',
          trailing: CustomIconWidget(
            iconName: 'chevron_right',
            color: theme.colorScheme.onSurfaceVariant,
            size: 20,
          ),
          onTap: onPrivacyPolicy,
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                CustomIconWidget(
                  iconName: 'shield',
                  color: theme.colorScheme.primary,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'All your data is stored locally on your device. We never collect or share your information.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
