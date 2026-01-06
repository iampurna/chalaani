import 'package:flutter/material.dart';

import './settings_item_widget.dart';
import './settings_section_widget.dart';

/// Business profile section with current business info
class BusinessProfileSectionWidget extends StatelessWidget {
  final String businessName;
  final int profileCompleteness;
  final VoidCallback onEditProfile;

  const BusinessProfileSectionWidget({
    super.key,
    required this.businessName,
    required this.profileCompleteness,
    required this.onEditProfile,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SettingsSectionWidget(
      title: 'BUSINESS PROFILE',
      children: [
        SettingsItemWidget(
          iconName: 'business',
          title: businessName,
          subtitle: 'Profile $profileCompleteness% complete',
          trailing: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: profileCompleteness == 100
                  ? theme.colorScheme.primary.withValues(alpha: 0.12)
                  : theme.colorScheme.error.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              profileCompleteness == 100 ? 'Complete' : 'Incomplete',
              style: theme.textTheme.labelSmall?.copyWith(
                color: profileCompleteness == 100
                    ? theme.colorScheme.primary
                    : theme.colorScheme.error,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          onTap: onEditProfile,
          showDivider: false,
        ),
      ],
    );
  }
}
