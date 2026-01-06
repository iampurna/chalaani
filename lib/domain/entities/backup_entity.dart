import 'package:equatable/equatable.dart';

class BackupEntity extends Equatable {
  final String id;
  final String filename;
  final DateTime createdAt;
  final int fileSize;
  final bool isEncrypted;
  final String filePath;
  final String status;

  const BackupEntity({
    required this.id,
    required this.filename,
    required this.createdAt,
    required this.fileSize,
    required this.isEncrypted,
    required this.filePath,
    required this.status,
  });

  @override
  List<Object?> get props => [
    id,
    filename,
    createdAt,
    fileSize,
    isEncrypted,
    filePath,
    status,
  ];
}

class BackupSettingsEntity extends Equatable {
  final bool autoBackupEnabled;
  final String backupFrequency;
  final DateTime? nextBackupTime;

  const BackupSettingsEntity({
    required this.autoBackupEnabled,
    required this.backupFrequency,
    this.nextBackupTime,
  });

  @override
  List<Object?> get props => [
    autoBackupEnabled,
    backupFrequency,
    nextBackupTime,
  ];
}
