import '../../domain/entities/backup_entity.dart';
import '../../domain/repositories/backup_repository.dart';
import '../datasources/backup_local_datasource.dart';
import '../models/backup_model.dart';

class BackupRepositoryImpl implements BackupRepository {
  final BackupLocalDataSource localDataSource;

  BackupRepositoryImpl(this.localDataSource);

  @override
  Future<BackupEntity> createBackup() async {
    return await localDataSource.createBackup();
  }

  @override
  Future<void> restoreBackup(String filePath) async {
    return await localDataSource.restoreBackup(filePath);
  }

  @override
  Future<List<BackupEntity>> getBackupHistory() async {
    return await localDataSource.getBackupHistory();
  }

  @override
  Future<void> deleteBackup(String id) async {
    return await localDataSource.deleteBackup(id);
  }

  @override
  Future<BackupSettingsEntity> getBackupSettings() async {
    return await localDataSource.getBackupSettings();
  }

  @override
  Future<void> updateBackupSettings(BackupSettingsEntity settings) async {
    final settingsModel = BackupSettingsModel(
      autoBackupEnabled: settings.autoBackupEnabled,
      backupFrequency: settings.backupFrequency,
      nextBackupTime: settings.nextBackupTime,
    );
    return await localDataSource.updateBackupSettings(settingsModel);
  }

  @override
  Future<Map<String, dynamic>> getStorageInfo() async {
    return await localDataSource.getStorageInfo();
  }
}
