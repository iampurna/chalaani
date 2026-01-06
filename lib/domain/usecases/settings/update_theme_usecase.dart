import '../../repositories/settings_repository.dart';

class UpdateThemeUseCase {
  final SettingsRepository repository;

  UpdateThemeUseCase(this.repository);

  Future<void> call(String theme) async {
    return await repository.updateTheme(theme);
  }
}
