import '../../repositories/backup_repository.dart';

class GetStorageInfoUseCase {
  final BackupRepository repository;

  GetStorageInfoUseCase(this.repository);

  Future<Map<String, dynamic>> call() async {
    return await repository.getStorageInfo();
  }
}
