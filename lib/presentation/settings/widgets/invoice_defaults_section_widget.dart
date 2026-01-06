import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';
import './settings_item_widget.dart';
import './settings_section_widget.dart';

/// Invoice defaults section with numbering, terms, and tax settings
class InvoiceDefaultsSectionWidget extends StatelessWidget {
  final String numberingFormat;
  final String defaultTerms;
  final String taxRate;
  final VoidCallback onNumberingChange;
  final VoidCallback onTermsChange;
  final VoidCallback onTaxRateChange;

  const InvoiceDefaultsSectionWidget({
    super.key,
    required this.numberingFormat,
    required this.defaultTerms,
    required this.taxRate,
    required this.onNumberingChange,
    required this.onTermsChange,
    required this.onTaxRateChange,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SettingsSectionWidget(
      title: 'INVOICE DEFAULTS',
      children: [
        SettingsItemWidget(
          iconName: 'format_list_numbered',
          title: 'Invoice Numbering',
          subtitle: numberingFormat,
          trailing: CustomIconWidget(
            iconName: 'chevron_right',
            color: theme.colorScheme.onSurfaceVariant,
            size: 20,
          ),
          onTap: onNumberingChange,
        ),
        SettingsItemWidget(
          iconName: 'description',
          title: 'Default Terms',
          subtitle: defaultTerms,
          trailing: CustomIconWidget(
            iconName: 'chevron_right',
            color: theme.colorScheme.onSurfaceVariant,
            size: 20,
          ),
          onTap: onTermsChange,
        ),
        SettingsItemWidget(
          iconName: 'percent',
          title: 'Default Tax Rate',
          subtitle: taxRate,
          trailing: CustomIconWidget(
            iconName: 'chevron_right',
            color: theme.colorScheme.onSurfaceVariant,
            size: 20,
          ),
          onTap: onTaxRateChange,
          showDivider: false,
        ),
      ],
    );
  }
}
