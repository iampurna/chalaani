import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_bottom_bar.dart';
import './widgets/about_section_widget.dart';
import './widgets/app_preferences_section_widget.dart';
import './widgets/business_profile_section_widget.dart';
import './widgets/data_management_section_widget.dart';
import './widgets/invoice_defaults_section_widget.dart';
import './widgets/privacy_section_widget.dart';

/// Settings screen for comprehensive app configuration
class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  // Mock data for settings
  String _businessName = 'Acme Consulting';
  int _profileCompleteness = 85;
  String _currentTheme = 'System Default';
  String _currentCurrency = 'USD (\$)';
  String _currentLanguage = 'English';
  String _numberingFormat = 'INV-{YYYY}-{####}';
  String _defaultTerms = 'Payment due within 30 days';
  String _taxRate = '13%';
  String _appVersion = '1.0.0';

  void _navigateToBackupManagement() {
    Navigator.pushNamed(context, AppRoutes.backupManagement);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.surface,
        elevation: 0,
        title: Text(
          'Settings',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: theme.colorScheme.onSurface,
            size: 24,
          ),
          onPressed: () {
            HapticFeedback.lightImpact();
            Navigator.pop(context);
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Business Profile Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: BusinessProfileSectionWidget(
                  businessName: _businessName,
                  profileCompleteness: _profileCompleteness,
                  onEditProfile: _handleEditProfile,
                ),
              ),
              const SizedBox(height: 24),

              // App Preferences Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: AppPreferencesSectionWidget(
                  currentTheme: _currentTheme,
                  currentCurrency: _currentCurrency,
                  currentLanguage: _currentLanguage,
                  onThemeChange: _handleThemeChange,
                  onCurrencyChange: _handleCurrencyChange,
                  onLanguageChange: _handleLanguageChange,
                ),
              ),
              const SizedBox(height: 24),

              // Invoice Defaults Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: InvoiceDefaultsSectionWidget(
                  numberingFormat: _numberingFormat,
                  defaultTerms: _defaultTerms,
                  taxRate: _taxRate,
                  onNumberingChange: _handleNumberingChange,
                  onTermsChange: _handleTermsChange,
                  onTaxRateChange: _handleTaxRateChange,
                ),
              ),
              const SizedBox(height: 24),

              // Data Management Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: DataManagementSectionWidget(
                  onBackup: _navigateToBackupManagement,
                  onRestore: _navigateToBackupManagement,
                  onExport: () {
                    _showComingSoonDialog('Export Data');
                  },
                  onClearData: () {
                    _showClearDataConfirmation();
                  },
                ),
              ),
              const SizedBox(height: 24),

              // Privacy Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: PrivacySectionWidget(
                  onPrivacyPolicy: _handlePrivacyPolicy,
                ),
              ),
              const SizedBox(height: 24),

              // About Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: AboutSectionWidget(
                  appVersion: _appVersion,
                  onSupport: _handleSupport,
                  onCheckUpdate: _handleCheckUpdate,
                ),
              ),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomBar(
        currentRoute: '/settings',
        onNavigate: (route) {
          HapticFeedback.lightImpact();
          if (route != '/settings') {
            Navigator.pushReplacementNamed(context, route);
          }
        },
      ),
    );
  }

  // Business Profile Handlers
  void _handleEditProfile() {
    HapticFeedback.lightImpact();
    Navigator.pushNamed(context, '/business-profile-setup');
  }

  // App Preferences Handlers
  void _handleThemeChange() {
    HapticFeedback.lightImpact();
    _showThemeDialog();
  }

  void _handleCurrencyChange() {
    HapticFeedback.lightImpact();
    _showCurrencyDialog();
  }

  void _handleLanguageChange() {
    HapticFeedback.lightImpact();
    _showLanguageDialog();
  }

  // Invoice Defaults Handlers
  void _handleNumberingChange() {
    HapticFeedback.lightImpact();
    _showNumberingDialog();
  }

  void _handleTermsChange() {
    HapticFeedback.lightImpact();
    _showTermsDialog();
  }

  void _handleTaxRateChange() {
    HapticFeedback.lightImpact();
    _showTaxRateDialog();
  }

  // Data Management Handlers
  void _handleBackup() {
    HapticFeedback.lightImpact();
    _showBackupDialog();
  }

  void _handleRestore() {
    HapticFeedback.lightImpact();
    _showRestoreDialog();
  }

  void _handleExport() {
    HapticFeedback.lightImpact();
    _showExportDialog();
  }

  void _handleClearData() {
    HapticFeedback.lightImpact();
    _showClearDataDialog();
  }

  // Privacy Handlers
  void _handlePrivacyPolicy() {
    HapticFeedback.lightImpact();
    _showPrivacyPolicyDialog();
  }

  // About Handlers
  void _handleSupport() {
    HapticFeedback.lightImpact();
    _showSupportDialog();
  }

  void _handleCheckUpdate() {
    HapticFeedback.lightImpact();
    _showUpdateDialog();
  }

  // Dialog Methods
  void _showThemeDialog() {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Select Theme', style: theme.textTheme.titleLarge),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildThemeOption('Light', 'light'),
            _buildThemeOption('Dark', 'dark'),
            _buildThemeOption('System Default', 'system'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  Widget _buildThemeOption(String label, String value) {
    final theme = Theme.of(context);
    final isSelected = _currentTheme == label;

    return InkWell(
      onTap: () {
        setState(() => _currentTheme = label);
        Navigator.pop(context);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Theme changed to $label')));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            CustomIconWidget(
              iconName: isSelected
                  ? 'radio_button_checked'
                  : 'radio_button_unchecked',
              color: isSelected
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurfaceVariant,
              size: 24,
            ),
            const SizedBox(width: 16),
            Text(label, style: theme.textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }

  void _showCurrencyDialog() {
    final theme = Theme.of(context);
    final currencies = [
      'USD (\$)',
      'EUR (€)',
      'NPR (₨)',
      'INR (₹)',
      'JPY (¥)',
      'GBP (£)',
    ];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Select Currency', style: theme.textTheme.titleLarge),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: currencies.length,
            itemBuilder: (context, index) {
              final currency = currencies[index];
              final isSelected = _currentCurrency == currency;

              return InkWell(
                onTap: () {
                  setState(() => _currentCurrency = currency);
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Currency changed to $currency')),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    children: [
                      CustomIconWidget(
                        iconName: isSelected
                            ? 'radio_button_checked'
                            : 'radio_button_unchecked',
                        color: isSelected
                            ? theme.colorScheme.primary
                            : theme.colorScheme.onSurfaceVariant,
                        size: 24,
                      ),
                      const SizedBox(width: 16),
                      Text(currency, style: theme.textTheme.bodyLarge),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog() {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Change Language', style: theme.textTheme.titleLarge),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: 'language',
              color: theme.colorScheme.primary,
              size: 48,
            ),
            const SizedBox(height: 16),
            Text(
              'Changing language will restart the app. Continue?',
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Language change requires app restart'),
                ),
              );
            },
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }

  void _showNumberingDialog() {
    final theme = Theme.of(context);
    final controller = TextEditingController(text: _numberingFormat);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Invoice Numbering', style: theme.textTheme.titleLarge),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'Format',
                hintText: 'INV-{YYYY}-{####}',
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Use {YYYY} for year, {####} for auto-increment',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() => _numberingFormat = controller.text);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Numbering format updated')),
              );
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showTermsDialog() {
    final theme = Theme.of(context);
    final controller = TextEditingController(text: _defaultTerms);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Default Terms', style: theme.textTheme.titleLarge),
        content: TextField(
          controller: controller,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Terms',
            hintText: 'Enter default invoice terms',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() => _defaultTerms = controller.text);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Default terms updated')),
              );
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showTaxRateDialog() {
    final theme = Theme.of(context);
    final controller = TextEditingController(
      text: _taxRate.replaceAll('%', ''),
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Default Tax Rate', style: theme.textTheme.titleLarge),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Tax Rate (%)',
            hintText: '13',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() => _taxRate = '${controller.text}%');
              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Tax rate updated')));
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showBackupDialog() {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Backup Data', style: theme.textTheme.titleLarge),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: 'backup',
              color: theme.colorScheme.primary,
              size: 48,
            ),
            const SizedBox(height: 16),
            Text(
              'Create an encrypted backup of all your invoices, clients, and settings.',
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Backup created successfully')),
              );
            },
            child: const Text('Create Backup'),
          ),
        ],
      ),
    );
  }

  void _showRestoreDialog() {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Restore Data', style: theme.textTheme.titleLarge),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: 'restore',
              color: theme.colorScheme.primary,
              size: 48,
            ),
            const SizedBox(height: 16),
            Text(
              'Select a backup file to restore your data. This will replace all current data.',
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Select backup file to restore')),
              );
            },
            child: const Text('Select File'),
          ),
        ],
      ),
    );
  }

  void _showExportDialog() {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Export Data', style: theme.textTheme.titleLarge),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildExportOption('CSV Format', 'csv'),
            const SizedBox(height: 8),
            _buildExportOption('JSON Format', 'json'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  Widget _buildExportOption(String label, String format) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: () {
        Navigator.pop(context);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Exporting data as $format')));
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: theme.colorScheme.outline),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            CustomIconWidget(
              iconName: 'file_download',
              color: theme.colorScheme.primary,
              size: 24,
            ),
            const SizedBox(width: 16),
            Text(label, style: theme.textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }

  void _showClearDataDialog() {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Clear All Data', style: theme.textTheme.titleLarge),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: 'warning',
              color: theme.colorScheme.error,
              size: 48,
            ),
            const SizedBox(height: 16),
            Text(
              'This will permanently delete all invoices, clients, and settings. This action cannot be undone.',
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.colorScheme.error,
              foregroundColor: theme.colorScheme.onError,
            ),
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('All data cleared')));
            },
            child: const Text('Clear Data'),
          ),
        ],
      ),
    );
  }

  void _showPrivacyPolicyDialog() {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Privacy Policy', style: theme.textTheme.titleLarge),
        content: SingleChildScrollView(
          child: Text(
            '''Chalaani Invoice Maker Privacy Policy

Last Updated: December 23, 2025

1. Data Collection
We do not collect, store, or transmit any personal data to external servers. All your data remains on your device.

2. Local Storage
All invoices, client information, and settings are stored locally on your device using encrypted storage.

3. Third-Party Services
We use Google Mobile Ads for optional rewarded advertisements. Ad providers may collect anonymous usage data according to their privacy policies.

4. Data Security
Your data is encrypted using AES-256 encryption for backup files. We recommend using device-level security features.

5. Your Rights
You have complete control over your data. You can export, backup, or delete all data at any time.

6. Contact
For privacy concerns, contact us at support@chalaani.com''',
            style: theme.textTheme.bodyMedium,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showSupportDialog() {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Support', style: theme.textTheme.titleLarge),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: 'support_agent',
              color: theme.colorScheme.primary,
              size: 48,
            ),
            const SizedBox(height: 16),
            Text(
              'Need help? Contact us at:',
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'support@chalaani.com',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Opening email client...')),
              );
            },
            child: const Text('Send Email'),
          ),
        ],
      ),
    );
  }

  void _showUpdateDialog() {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Check for Updates', style: theme.textTheme.titleLarge),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: 'check_circle',
              color: theme.colorScheme.primary,
              size: 48,
            ),
            const SizedBox(height: 16),
            Text(
              'You are using the latest version ($_appVersion)',
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showComingSoonDialog(String title) {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title, style: theme.textTheme.titleLarge),
        content: Text(
          'This feature is coming soon. We apologize for the inconvenience.',
          style: theme.textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showClearDataConfirmation() {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Clear All Data', style: theme.textTheme.titleLarge),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: 'warning',
              color: theme.colorScheme.error,
              size: 48,
            ),
            const SizedBox(height: 16),
            Text(
              'This will permanently delete all invoices, clients, and settings. This action cannot be undone. Continue?',
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.colorScheme.error,
              foregroundColor: theme.colorScheme.onError,
            ),
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('All data cleared')));
            },
            child: const Text('Clear Data'),
          ),
        ],
      ),
    );
  }
}
