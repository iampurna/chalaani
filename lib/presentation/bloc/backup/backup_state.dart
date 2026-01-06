import 'package:equatable/equatable.dart';

import '../../../domain/entities/backup_entity.dart';

abstract class BackupState extends Equatable {
  const BackupState();

  @override
  List<Object?> get props => [];
}

class BackupInitial extends BackupState {}

class BackupLoading extends BackupState {}

class BackupLoaded extends BackupState {
  final List<BackupEntity> backups;
  final BackupSettingsEntity settings;
  final Map<String, dynamic> storageInfo;

  const BackupLoaded({
    required this.backups,
    required this.settings,
    required this.storageInfo,
  });

  @override
  List<Object?> get props => [backups, settings, storageInfo];
}

class BackupOperationInProgress extends BackupState {
  final String message;

  const BackupOperationInProgress(this.message);

  @override
  List<Object?> get props => [message];
}

class BackupOperationSuccess extends BackupState {
  final String message;

  const BackupOperationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class BackupError extends BackupState {
  final String message;
  final bool canRetry;
  final void Function()? onRetry;

  const BackupError(this.message, {this.canRetry = false, this.onRetry});

  @override
  List<Object?> get props => [message, canRetry];
}
