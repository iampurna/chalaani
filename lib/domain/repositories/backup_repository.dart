import '../entities/backup_entity.dart';

abstract class BackupRepository {
  Future<BackupEntity> createBackup();
  Future<void> restoreBackup(String filePath);
  Future<List<BackupEntity>> getBackupHistory();
  Future<void> deleteBackup(String id);
  Future<BackupSettingsEntity> getBackupSettings();
  Future<void> updateBackupSettings(BackupSettingsEntity settings);
  Future<Map<String, dynamic>> getStorageInfo();
}
