import '../../domain/entities/settings_entity.dart';
import '../datasources/settings_local_datasource.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsLocalDataSource localDataSource;

  SettingsRepositoryImpl(this.localDataSource);

  @override
  Future<SettingsEntity> getSettings() async {
    return await localDataSource.getSettings();
  }

  @override
  Future<void> updateTheme(String theme) async {
    await localDataSource.updateTheme(theme);
  }

  @override
  Future<void> updateCurrency(String currency) async {
    await localDataSource.updateCurrency(currency);
  }

  @override
  Future<void> updateLanguage(String language) async {
    await localDataSource.updateLanguage(language);
  }

  @override
  Future<void> updateNumberingFormat(String format) async {
    await localDataSource.updateNumberingFormat(format);
  }

  @override
  Future<void> updateDefaultTerms(String terms) async {
    await localDataSource.updateDefaultTerms(terms);
  }

  @override
  Future<void> updateTaxRate(String taxRate) async {
    await localDataSource.updateTaxRate(taxRate);
  }
}

class SettingsRepository {}
