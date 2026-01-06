import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/backup/create_backup_usecase.dart';
import '../../../domain/usecases/backup/delete_backup_usecase.dart';
import '../../../domain/usecases/backup/get_backup_history_usecase.dart';
import '../../../domain/usecases/backup/get_backup_settings_usecase.dart';
import '../../../domain/usecases/backup/get_storage_info_usecase.dart';
import '../../../domain/usecases/backup/restore_backup_usecase.dart';
import '../../../domain/usecases/backup/update_backup_settings_usecase.dart';
import './backup_event.dart';
import './backup_state.dart';

class BackupBloc extends Bloc<BackupEvent, BackupState> {
  final CreateBackupUseCase createBackupUseCase;
  final RestoreBackupUseCase restoreBackupUseCase;
  final GetBackupHistoryUseCase getBackupHistoryUseCase;
  final DeleteBackupUseCase deleteBackupUseCase;
  final GetBackupSettingsUseCase getBackupSettingsUseCase;
  final UpdateBackupSettingsUseCase updateBackupSettingsUseCase;
  final GetStorageInfoUseCase getStorageInfoUseCase;

  static const int _maxRetries = 3;
  static const Duration _timeout = Duration(seconds: 10);
  static const Duration _retryDelay = Duration(seconds: 2);

  BackupBloc({
    required this.createBackupUseCase,
    required this.restoreBackupUseCase,
    required this.getBackupHistoryUseCase,
    required this.deleteBackupUseCase,
    required this.getBackupSettingsUseCase,
    required this.updateBackupSettingsUseCase,
    required this.getStorageInfoUseCase,
  }) : super(BackupInitial()) {
    on<LoadBackupData>(_onLoadBackupData);
    on<CreateBackup>(_onCreateBackup);
    on<RestoreBackup>(_onRestoreBackup);
    on<DeleteBackup>(_onDeleteBackup);
    on<UpdateBackupSettings>(_onUpdateBackupSettings);
    on<LoadStorageInfo>(_onLoadStorageInfo);
  }

  Future<void> _onLoadBackupData(
    LoadBackupData event,
    Emitter<BackupState> emit,
  ) async {
    emit(BackupLoading());
    try {
      final backups = await getBackupHistoryUseCase().timeout(_timeout);
      final settings = await getBackupSettingsUseCase().timeout(_timeout);
      final storageInfo = await getStorageInfoUseCase().timeout(_timeout);

      emit(
        BackupLoaded(
          backups: backups,
          settings: settings,
          storageInfo: storageInfo,
        ),
      );
    } on TimeoutException {
      emit(
        BackupError(
          'Operation timed out. Please check your connection.',
          canRetry: true,
          onRetry: () => add(LoadBackupData()),
        ),
      );
    } catch (e) {
      emit(
        BackupError(
          'Failed to load backup data: ${e.toString()}',
          canRetry: true,
          onRetry: () => add(LoadBackupData()),
        ),
      );
    }
  }

  Future<void> _onCreateBackup(
    CreateBackup event,
    Emitter<BackupState> emit,
  ) async {
    emit(const BackupOperationInProgress('Creating backup...'));
    try {
      await createBackupUseCase().timeout(_timeout);
      emit(const BackupOperationSuccess('Backup created successfully'));
      add(LoadBackupData());
    } on TimeoutException {
      emit(
        BackupError(
          'Backup creation timed out',
          canRetry: true,
          onRetry: () => add(CreateBackup()),
        ),
      );
    } catch (e) {
      emit(
        BackupError(
          'Failed to create backup: ${e.toString()}',
          canRetry: true,
          onRetry: () => add(CreateBackup()),
        ),
      );
    }
  }

  Future<void> _onRestoreBackup(
    RestoreBackup event,
    Emitter<BackupState> emit,
  ) async {
    emit(const BackupOperationInProgress('Restoring backup...'));
    try {
      await restoreBackupUseCase(event.filePath).timeout(_timeout);
      emit(const BackupOperationSuccess('Backup restored successfully'));
      add(LoadBackupData());
    } on TimeoutException {
      emit(
        BackupError(
          'Restore operation timed out',
          canRetry: true,
          onRetry: () => add(RestoreBackup(event.filePath)),
        ),
      );
    } catch (e) {
      emit(
        BackupError(
          'Failed to restore backup: ${e.toString()}',
          canRetry: true,
          onRetry: () => add(RestoreBackup(event.filePath)),
        ),
      );
    }
  }

  Future<void> _onDeleteBackup(
    DeleteBackup event,
    Emitter<BackupState> emit,
  ) async {
    try {
      await deleteBackupUseCase(event.id).timeout(_timeout);
      emit(const BackupOperationSuccess('Backup deleted successfully'));
      add(LoadBackupData());
    } on TimeoutException {
      emit(
        BackupError(
          'Delete operation timed out',
          canRetry: true,
          onRetry: () => add(DeleteBackup(event.id)),
        ),
      );
    } catch (e) {
      emit(
        BackupError(
          'Failed to delete backup: ${e.toString()}',
          canRetry: true,
          onRetry: () => add(DeleteBackup(event.id)),
        ),
      );
    }
  }

  Future<void> _onUpdateBackupSettings(
    UpdateBackupSettings event,
    Emitter<BackupState> emit,
  ) async {
    try {
      await updateBackupSettingsUseCase(event.settings).timeout(_timeout);
      emit(const BackupOperationSuccess('Settings updated successfully'));
      add(LoadBackupData());
    } on TimeoutException {
      emit(
        BackupError(
          'Update operation timed out',
          canRetry: true,
          onRetry: () => add(UpdateBackupSettings(event.settings)),
        ),
      );
    } catch (e) {
      emit(
        BackupError(
          'Failed to update settings: ${e.toString()}',
          canRetry: true,
          onRetry: () => add(UpdateBackupSettings(event.settings)),
        ),
      );
    }
  }

  Future<void> _onLoadStorageInfo(
    LoadStorageInfo event,
    Emitter<BackupState> emit,
  ) async {
    try {
      final storageInfo = await getStorageInfoUseCase().timeout(_timeout);
      if (state is BackupLoaded) {
        final currentState = state as BackupLoaded;
        emit(
          BackupLoaded(
            backups: currentState.backups,
            settings: currentState.settings,
            storageInfo: storageInfo,
          ),
        );
      }
    } catch (e) {
      // Silent fail for storage info updates
    }
  }
}
