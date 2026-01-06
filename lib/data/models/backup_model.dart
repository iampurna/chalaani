import '../../domain/entities/backup_entity.dart';

class BackupModel extends BackupEntity {
  const BackupModel({
    required super.id,
    required super.filename,
    required super.createdAt,
    required super.fileSize,
    required super.isEncrypted,
    required super.filePath,
    required super.status,
  });

  factory BackupModel.fromJson(Map<String, dynamic> json) {
    return BackupModel(
      id: json['id'] as String,
      filename: json['filename'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      fileSize: json['fileSize'] as int,
      isEncrypted: json['isEncrypted'] as bool,
      filePath: json['filePath'] as String,
      status: json['status'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'filename': filename,
      'createdAt': createdAt.toIso8601String(),
      'fileSize': fileSize,
      'isEncrypted': isEncrypted,
      'filePath': filePath,
      'status': status,
    };
  }
}

class BackupSettingsModel extends BackupSettingsEntity {
  const BackupSettingsModel({
    required super.autoBackupEnabled,
    required super.backupFrequency,
    super.nextBackupTime,
  });

  factory BackupSettingsModel.fromJson(Map<String, dynamic> json) {
    return BackupSettingsModel(
      autoBackupEnabled: json['autoBackupEnabled'] as bool,
      backupFrequency: json['backupFrequency'] as String,
      nextBackupTime: json['nextBackupTime'] != null
          ? DateTime.parse(json['nextBackupTime'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'autoBackupEnabled': autoBackupEnabled,
      'backupFrequency': backupFrequency,
      'nextBackupTime': nextBackupTime?.toIso8601String(),
    };
  }
}
