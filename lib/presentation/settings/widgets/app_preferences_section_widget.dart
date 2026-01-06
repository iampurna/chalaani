import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';
import './settings_item_widget.dart';
import './settings_section_widget.dart';

/// App preferences section with theme, currency, and language settings
class AppPreferencesSectionWidget extends StatelessWidget {
  final String currentTheme;
  final String currentCurrency;
  final String currentLanguage;
  final VoidCallback onThemeChange;
  final VoidCallback onCurrencyChange;
  final VoidCallback onLanguageChange;

  const AppPreferencesSectionWidget({
    super.key,
    required this.currentTheme,
    required this.currentCurrency,
    required this.currentLanguage,
    required this.onThemeChange,
    required this.onCurrencyChange,
    required this.onLanguageChange,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SettingsSectionWidget(
      title: 'APP PREFERENCES',
      children: [
        SettingsItemWidget(
          iconName: 'brightness_6',
          title: 'Theme',
          subtitle: currentTheme,
          trailing: CustomIconWidget(
            iconName: 'chevron_right',
            color: theme.colorScheme.onSurfaceVariant,
            size: 20,
          ),
          onTap: onThemeChange,
        ),
        SettingsItemWidget(
          iconName: 'attach_money',
          title: 'Default Currency',
          subtitle: currentCurrency,
          trailing: CustomIconWidget(
            iconName: 'chevron_right',
            color: theme.colorScheme.onSurfaceVariant,
            size: 20,
          ),
          onTap: onCurrencyChange,
        ),
        SettingsItemWidget(
          iconName: 'language',
          title: 'Language',
          subtitle: currentLanguage,
          trailing: CustomIconWidget(
            iconName: 'chevron_right',
            color: theme.colorScheme.onSurfaceVariant,
            size: 20,
          ),
          onTap: onLanguageChange,
          showDivider: false,
        ),
      ],
    );
  }
}
