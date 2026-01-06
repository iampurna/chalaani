import '../../entities/backup_entity.dart';
import '../../repositories/backup_repository.dart';

class UpdateBackupSettingsUseCase {
  final BackupRepository repository;

  UpdateBackupSettingsUseCase(this.repository);

  Future<void> call(BackupSettingsEntity settings) async {
    return await repository.updateBackupSettings(settings);
  }
}
