import '../models/settings_model.dart';
import '../../domain/entities/settings_entity.dart';
import '../../core/json_storage.dart';

class SettingsLocalDataSource {
  final JsonStorage jsonStorage;

  SettingsLocalDataSource(this.jsonStorage);

  Future<SettingsEntity> getSettings() async {
    try {
      final data = await jsonStorage.getData('settings');
      if (data != null) {
        return SettingsModel.fromJson(data);
      }
      return _getDefaultSettings();
    } catch (e) {
      throw Exception('Failed to load settings: $e');
    }
  }

  Future<void> saveSettings(SettingsEntity settings) async {
    try {
      final data = SettingsModel.fromEntity(settings).toJson();
      await jsonStorage.saveData('settings', data);
    } catch (e) {
      throw Exception('Failed to save settings: $e');
    }
  }

  Future<void> updateTheme(String theme) async {
    try {
      final settings = await getSettings();
      final updatedSettings = SettingsEntity(
        currentTheme: theme,
        currentCurrency: settings.currentCurrency,
        currentLanguage: settings.currentLanguage,
        numberingFormat: settings.numberingFormat,
        defaultTerms: settings.defaultTerms,
        taxRate: settings.taxRate,
      );
      await saveSettings(updatedSettings);
    } catch (e) {
      throw Exception('Failed to update theme: $e');
    }
  }

  Future<void> updateCurrency(String currency) async {
    try {
      final settings = await getSettings();
      final updatedSettings = SettingsEntity(
        currentTheme: settings.currentTheme,
        currentCurrency: currency,
        currentLanguage: settings.currentLanguage,
        numberingFormat: settings.numberingFormat,
        defaultTerms: settings.defaultTerms,
        taxRate: settings.taxRate,
      );
      await saveSettings(updatedSettings);
    } catch (e) {
      throw Exception('Failed to update currency: $e');
    }
  }

  Future<void> updateLanguage(String language) async {
    try {
      final settings = await getSettings();
      final updatedSettings = SettingsEntity(
        currentTheme: settings.currentTheme,
        currentCurrency: settings.currentCurrency,
        currentLanguage: language,
        numberingFormat: settings.numberingFormat,
        defaultTerms: settings.defaultTerms,
        taxRate: settings.taxRate,
      );
      await saveSettings(updatedSettings);
    } catch (e) {
      throw Exception('Failed to update language: $e');
    }
  }

  Future<void> updateNumberingFormat(String format) async {
    try {
      final settings = await getSettings();
      final updatedSettings = SettingsEntity(
        currentTheme: settings.currentTheme,
        currentCurrency: settings.currentCurrency,
        currentLanguage: settings.currentLanguage,
        numberingFormat: format,
        defaultTerms: settings.defaultTerms,
        taxRate: settings.taxRate,
      );
      await saveSettings(updatedSettings);
    } catch (e) {
      throw Exception('Failed to update numbering format: $e');
    }
  }

  Future<void> updateDefaultTerms(String terms) async {
    try {
      final settings = await getSettings();
      final updatedSettings = SettingsEntity(
        currentTheme: settings.currentTheme,
        currentCurrency: settings.currentCurrency,
        currentLanguage: settings.currentLanguage,
        numberingFormat: settings.numberingFormat,
        defaultTerms: terms,
        taxRate: settings.taxRate,
      );
      await saveSettings(updatedSettings);
    } catch (e) {
      throw Exception('Failed to update default terms: $e');
    }
  }

  Future<void> updateTaxRate(String taxRate) async {
    try {
      final settings = await getSettings();
      final updatedSettings = SettingsEntity(
        currentTheme: settings.currentTheme,
        currentCurrency: settings.currentCurrency,
        currentLanguage: settings.currentLanguage,
        numberingFormat: settings.numberingFormat,
        defaultTerms: settings.defaultTerms,
        taxRate: taxRate,
      );
      await saveSettings(updatedSettings);
    } catch (e) {
      throw Exception('Failed to update tax rate: $e');
    }
  }

  SettingsEntity _getDefaultSettings() {
    return const SettingsEntity(
      currentTheme: 'System Default',
      currentCurrency: 'USD (\$)',
      currentLanguage: 'English',
      numberingFormat: 'INV-{YYYY}-{####}',
      defaultTerms: 'Payment due within 30 days',
      taxRate: '13%',
    );
  }
}
