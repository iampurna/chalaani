import '../entities/settings_entity.dart';

abstract class SettingsRepository {
  Future<SettingsEntity> getSettings();
  Future<void> updateTheme(String theme);
  Future<void> updateCurrency(String currency);
  Future<void> updateLanguage(String language);
  Future<void> updateNumberingFormat(String format);
  Future<void> updateDefaultTerms(String terms);
  Future<void> updateTaxRate(String taxRate);
}
