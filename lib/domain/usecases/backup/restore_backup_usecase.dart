import '../../repositories/backup_repository.dart';

class RestoreBackupUseCase {
  final BackupRepository repository;

  RestoreBackupUseCase(this.repository);

  Future<void> call(String filePath) async {
    return await repository.restoreBackup(filePath);
  }
}
