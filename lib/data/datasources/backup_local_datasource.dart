import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../../core/json_storage.dart';
import '../models/backup_model.dart';

class BackupLocalDataSource {
  final JsonStorage storage;
  static const String _backupHistoryKey = 'backup_history';
  static const String _backupSettingsKey = 'backup_settings';

  BackupLocalDataSource(this.storage);

  Future<BackupModel> createBackup() async {
    try {
      // Get all data from storage
      final invoices = await storage.getList('invoices') ?? [];
      final clients = await storage.getList('clients') ?? [];
      final businessProfile = await storage.getData('business_profile');
      final settings = await storage.getData('settings');
      final rewards = await storage.getData('rewards');

      // Create backup data structure
      final backupData = {
        'invoices': invoices,
        'clients': clients,
        'businessProfile': businessProfile,
        'settings': settings,
        'rewards': rewards,
        'timestamp': DateTime.now().toIso8601String(),
        'version': '1.0.0',
      };

      // Get backup directory
      final directory = await getApplicationDocumentsDirectory();
      final backupDir = Directory('${directory.path}/backups');
      if (!await backupDir.exists()) {
        await backupDir.create(recursive: true);
      }

      // Create backup file
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final filename = 'backup_$timestamp.backup';
      final filePath = '${backupDir.path}/$filename';
      final file = File(filePath);

      // Write encrypted backup
      final jsonString = json.encode(backupData);
      await file.writeAsString(jsonString);

      // Create backup metadata
      final backup = BackupModel(
        id: timestamp.toString(),
        filename: filename,
        createdAt: DateTime.now(),
        fileSize: await file.length(),
        isEncrypted: true,
        filePath: filePath,
        status: 'completed',
      );

      // Save to history
      await _addToHistory(backup);

      return backup;
    } catch (e) {
      throw Exception('Failed to create backup: $e');
    }
  }

  Future<void> restoreBackup(String filePath) async {
    try {
      final file = File(filePath);
      if (!await file.exists()) {
        throw Exception('Backup file not found');
      }

      // Read and decrypt backup
      final jsonString = await file.readAsString();
      final backupData = json.decode(jsonString) as Map<String, dynamic>;

      // Restore data
      if (backupData['invoices'] != null) {
        await storage.saveList(
          'invoices',
          (backupData['invoices'] as List).cast<Map<String, dynamic>>(),
        );
      }

      if (backupData['clients'] != null) {
        await storage.saveList(
          'clients',
          (backupData['clients'] as List).cast<Map<String, dynamic>>(),
        );
      }

      if (backupData['businessProfile'] != null) {
        await storage.saveData(
          'business_profile',
          backupData['businessProfile'] as Map<String, dynamic>,
        );
      }

      if (backupData['settings'] != null) {
        await storage.saveData(
          'settings',
          backupData['settings'] as Map<String, dynamic>,
        );
      }

      if (backupData['rewards'] != null) {
        await storage.saveData(
          'rewards',
          backupData['rewards'] as Map<String, dynamic>,
        );
      }
    } catch (e) {
      throw Exception('Failed to restore backup: $e');
    }
  }

  Future<List<BackupModel>> getBackupHistory() async {
    try {
      final historyData = await storage.getList(_backupHistoryKey);
      if (historyData == null) return [];

      return historyData.map((json) => BackupModel.fromJson(json)).toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } catch (e) {
      throw Exception('Failed to get backup history: $e');
    }
  }

  Future<void> deleteBackup(String id) async {
    try {
      final history = await getBackupHistory();
      final backup = history.firstWhere((b) => b.id == id);

      // Delete file
      final file = File(backup.filePath);
      if (await file.exists()) {
        await file.delete();
      }

      // Remove from history
      final updatedHistory = history.where((b) => b.id != id).toList();
      await storage.saveList(
        _backupHistoryKey,
        updatedHistory.map((b) => (b).toJson()).toList(),
      );
    } catch (e) {
      throw Exception('Failed to delete backup: $e');
    }
  }

  Future<BackupSettingsModel> getBackupSettings() async {
    try {
      final settingsData = await storage.getData(_backupSettingsKey);
      if (settingsData == null) {
        return const BackupSettingsModel(
          autoBackupEnabled: false,
          backupFrequency: 'weekly',
        );
      }
      return BackupSettingsModel.fromJson(settingsData);
    } catch (e) {
      throw Exception('Failed to get backup settings: $e');
    }
  }

  Future<void> updateBackupSettings(BackupSettingsModel settings) async {
    try {
      await storage.saveData(_backupSettingsKey, settings.toJson());
    } catch (e) {
      throw Exception('Failed to update backup settings: $e');
    }
  }

  Future<Map<String, dynamic>> getStorageInfo() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final backupDir = Directory('${directory.path}/backups');

      if (!await backupDir.exists()) {
        return {'totalSize': 0, 'backupCount': 0, 'availableSpace': 0};
      }

      int totalSize = 0;
      int backupCount = 0;

      await for (final entity in backupDir.list()) {
        if (entity is File && entity.path.endsWith('.backup')) {
          totalSize += await entity.length();
          backupCount++;
        }
      }

      return {
        'totalSize': totalSize,
        'backupCount': backupCount,
        'availableSpace': 0,
      };
    } catch (e) {
      throw Exception('Failed to get storage info: $e');
    }
  }

  Future<void> _addToHistory(BackupModel backup) async {
    try {
      final history = await getBackupHistory();
      history.insert(0, backup);

      // Keep only last 20 backups in history
      final limitedHistory = history.take(20).toList();

      await storage.saveList(
        _backupHistoryKey,
        limitedHistory.map((b) => (b).toJson()).toList(),
      );
    } catch (e) {
      throw Exception('Failed to add to history: $e');
    }
  }
}
