import '../../entities/backup_entity.dart';
import '../../repositories/backup_repository.dart';

class GetBackupHistoryUseCase {
  final BackupRepository repository;

  GetBackupHistoryUseCase(this.repository);

  Future<List<BackupEntity>> call() async {
    return await repository.getBackupHistory();
  }
}
