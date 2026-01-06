import 'package:equatable/equatable.dart';

import '../../../domain/entities/backup_entity.dart';

abstract class BackupEvent extends Equatable {
  const BackupEvent();

  @override
  List<Object?> get props => [];
}

class LoadBackupData extends BackupEvent {}

class CreateBackup extends BackupEvent {}

class RestoreBackup extends BackupEvent {
  final String filePath;

  const RestoreBackup(this.filePath);

  @override
  List<Object?> get props => [filePath];
}

class DeleteBackup extends BackupEvent {
  final String id;

  const DeleteBackup(this.id);

  @override
  List<Object?> get props => [id];
}

class UpdateBackupSettings extends BackupEvent {
  final BackupSettingsEntity settings;

  const UpdateBackupSettings(this.settings);

  @override
  List<Object?> get props => [settings];
}

class LoadStorageInfo extends BackupEvent {}
