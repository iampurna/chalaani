import '../../entities/backup_entity.dart';
import '../../repositories/backup_repository.dart';

class CreateBackupUseCase {
  final BackupRepository repository;

  CreateBackupUseCase(this.repository);

  Future<BackupEntity> call() async {
    return await repository.createBackup();
  }
}
