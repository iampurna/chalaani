import '../../repositories/backup_repository.dart';

class DeleteBackupUseCase {
  final BackupRepository repository;

  DeleteBackupUseCase(this.repository);

  Future<void> call(String id) async {
    return await repository.deleteBackup(id);
  }
}
