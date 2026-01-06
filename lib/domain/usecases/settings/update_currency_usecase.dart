import '../../repositories/settings_repository.dart';

class UpdateCurrencyUseCase {
  final SettingsRepository repository;

  UpdateCurrencyUseCase(this.repository);

  Future<void> call(String currency) async {
    return await repository.updateCurrency(currency);
  }
}
