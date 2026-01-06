import '../../entities/backup_entity.dart';
import '../../repositories/backup_repository.dart';

class GetBackupSettingsUseCase {
  final BackupRepository repository;

  GetBackupSettingsUseCase(this.repository);

  Future<BackupSettingsEntity> call() async {
    return await repository.getBackupSettings();
  }
}
