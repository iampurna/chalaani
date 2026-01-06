import 'package:get_it/get_it.dart';

import '../core/json_storage.dart';
import '../data/datasources/analytics_local_datasource.dart';
import '../data/datasources/backup_local_datasource.dart';
import '../data/datasources/business_profile_local_datasource.dart';
import '../data/datasources/client_local_datasource.dart';
import '../data/datasources/invoice_local_datasource.dart';
import '../data/datasources/reward_local_datasource.dart';
import '../data/datasources/settings_local_datasource.dart';
import '../data/repositories/analytics_repository_impl.dart';
import '../data/repositories/backup_repository_impl.dart';
import '../data/repositories/business_profile_repository_impl.dart';
import '../data/repositories/client_repository_impl.dart';
import '../data/repositories/invoice_repository_impl.dart';
import '../data/repositories/reward_repository_impl.dart';
import '../data/repositories/settings_repository_impl.dart';
import '../domain/repositories/analytics_repository.dart';
import '../domain/repositories/backup_repository.dart';
import '../domain/repositories/business_profile_repository.dart';
import '../domain/repositories/client_repository.dart';
import '../domain/repositories/invoice_repository.dart';
import '../domain/repositories/reward_repository.dart';
import '../domain/usecases/analytics/get_analytics_usecase.dart';
import '../domain/usecases/backup/create_backup_usecase.dart';
import '../domain/usecases/backup/delete_backup_usecase.dart';
import '../domain/usecases/backup/get_backup_history_usecase.dart';
import '../domain/usecases/backup/get_backup_settings_usecase.dart';
import '../domain/usecases/backup/get_storage_info_usecase.dart';
import '../domain/usecases/backup/restore_backup_usecase.dart';
import '../domain/usecases/backup/update_backup_settings_usecase.dart';
import '../domain/usecases/business_profile/get_business_profile_usecase.dart';
import '../domain/usecases/business_profile/save_business_profile_usecase.dart';
import '../domain/usecases/client/create_client_usecase.dart';
import '../domain/usecases/client/delete_client_usecase.dart';
import '../domain/usecases/client/filter_clients_usecase.dart';
import '../domain/usecases/client/get_clients_usecase.dart';
import '../domain/usecases/client/search_clients_usecase.dart';
import '../domain/usecases/client/update_client_usecase.dart';
import '../domain/usecases/invoice/create_invoice_usecase.dart';
import '../domain/usecases/invoice/delete_invoice_usecase.dart';
import '../domain/usecases/invoice/filter_invoices_usecase.dart';
import '../domain/usecases/invoice/get_invoices_usecase.dart';
import '../domain/usecases/invoice/get_statistics_usecase.dart';
import '../domain/usecases/invoice/search_invoices_usecase.dart';
import '../domain/usecases/invoice/update_invoice_usecase.dart';
import '../domain/usecases/reward/claim_daily_reward_usecase.dart';
import '../domain/usecases/reward/get_reward_data_usecase.dart';
import '../domain/usecases/reward/unlock_feature_usecase.dart';
import '../domain/usecases/reward/watch_ad_usecase.dart';
import '../domain/usecases/settings/get_settings_usecase.dart';
import '../domain/usecases/settings/update_currency_usecase.dart';
import '../domain/usecases/settings/update_theme_usecase.dart';
import '../presentation/bloc/analytics/analytics_bloc.dart';
import '../presentation/bloc/backup/backup_bloc.dart';
import '../presentation/bloc/business_profile/business_profile_bloc.dart';
import '../presentation/bloc/client/client_bloc.dart';
import '../presentation/bloc/invoice/invoice_bloc.dart';
import '../presentation/bloc/reward/reward_bloc.dart';
import '../presentation/bloc/settings/settings_bloc.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  // Use JSON storage for all platforms
  final jsonStorage = await JsonStorage.getInstance();
  sl.registerLazySingleton<JsonStorage>(() => jsonStorage);

  // Data sources with JSON storage
  sl.registerLazySingleton(() => InvoiceLocalDataSource(jsonStorage));
  sl.registerLazySingleton(() => ClientLocalDataSource(jsonStorage));
  sl.registerLazySingleton(() => RewardLocalDataSource(jsonStorage));
  sl.registerLazySingleton(() => BusinessProfileLocalDataSource(jsonStorage));
  sl.registerLazySingleton(() => SettingsLocalDataSource(jsonStorage));
  sl.registerLazySingleton(() => BackupLocalDataSource(jsonStorage));
  sl.registerLazySingleton(() => AnalyticsLocalDataSource(jsonStorage));

  // Repositories
  sl.registerLazySingleton<InvoiceRepository>(
    () => InvoiceRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<ClientRepository>(() => ClientRepositoryImpl(sl()));
  sl.registerLazySingleton<RewardRepository>(() => RewardRepositoryImpl(sl()));
  sl.registerLazySingleton<BusinessProfileRepository>(
    () => BusinessProfileRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<BackupRepository>(() => BackupRepositoryImpl(sl()));
  sl.registerLazySingleton<AnalyticsRepository>(
    () => AnalyticsRepositoryImpl(sl()),
  );

  // Use cases - Analytics
  sl.registerLazySingleton(() => GetAnalyticsUseCase(sl()));

  // Use cases - Invoice
  sl.registerLazySingleton(() => GetInvoicesUseCase(sl()));
  sl.registerLazySingleton(() => CreateInvoiceUseCase(sl()));
  sl.registerLazySingleton(() => UpdateInvoiceUseCase(sl()));
  sl.registerLazySingleton(() => DeleteInvoiceUseCase(sl()));
  sl.registerLazySingleton(() => SearchInvoicesUseCase(sl()));
  sl.registerLazySingleton(() => GetStatisticsUseCase(sl()));
  sl.registerLazySingleton(() => FilterInvoicesUseCase(sl()));

  // Use cases - Client
  sl.registerLazySingleton(() => GetClientsUseCase(sl()));
  sl.registerLazySingleton(() => CreateClientUseCase(sl()));
  sl.registerLazySingleton(() => UpdateClientUseCase(sl()));
  sl.registerLazySingleton(() => DeleteClientUseCase(sl()));
  sl.registerLazySingleton(() => SearchClientsUseCase(sl()));
  sl.registerLazySingleton(() => FilterClientsUseCase(sl()));

  // Use cases - Reward
  sl.registerLazySingleton(() => GetRewardDataUseCase(sl()));
  sl.registerLazySingleton(() => ClaimDailyRewardUseCase(sl()));
  sl.registerLazySingleton(() => WatchAdUseCase(sl()));
  sl.registerLazySingleton(() => UnlockFeatureUseCase(sl()));

  // Use cases - Business Profile
  sl.registerLazySingleton(() => GetBusinessProfileUseCase(sl()));
  sl.registerLazySingleton(() => SaveBusinessProfileUseCase(sl()));

  // Use cases - Settings
  sl.registerLazySingleton(() => GetSettingsUseCase(sl()));
  sl.registerLazySingleton(() => UpdateThemeUseCase(sl()));
  sl.registerLazySingleton(() => UpdateCurrencyUseCase(sl()));

  // Use cases - Backup
  sl.registerLazySingleton(() => CreateBackupUseCase(sl()));
  sl.registerLazySingleton(() => RestoreBackupUseCase(sl()));
  sl.registerLazySingleton(() => GetBackupHistoryUseCase(sl()));
  sl.registerLazySingleton(() => DeleteBackupUseCase(sl()));
  sl.registerLazySingleton(() => GetBackupSettingsUseCase(sl()));
  sl.registerLazySingleton(() => UpdateBackupSettingsUseCase(sl()));
  sl.registerLazySingleton(() => GetStorageInfoUseCase(sl()));

  // BLoCs
  sl.registerFactory(
    () => InvoiceBloc(
      getInvoicesUseCase: sl(),
      createInvoiceUseCase: sl(),
      updateInvoiceUseCase: sl(),
      deleteInvoiceUseCase: sl(),
      searchInvoicesUseCase: sl(),
      getStatisticsUseCase: sl(),
      filterInvoicesUseCase: sl(),
    ),
  );

  sl.registerFactory(
    () => ClientBloc(
      getClientsUseCase: sl(),
      createClientUseCase: sl(),
      updateClientUseCase: sl(),
      deleteClientUseCase: sl(),
      searchClientsUseCase: sl(),
      filterClientsUseCase: sl(),
    ),
  );

  sl.registerFactory(
    () => RewardBloc(
      getRewardDataUseCase: sl(),
      claimDailyRewardUseCase: sl(),
      watchAdUseCase: sl(),
      unlockFeatureUseCase: sl(),
    ),
  );

  sl.registerFactory(
    () => BusinessProfileBloc(
      getBusinessProfileUseCase: sl(),
      saveBusinessProfileUseCase: sl(),
    ),
  );

  sl.registerFactory(
    () => SettingsBloc(
      getSettingsUseCase: sl(),
      updateThemeUseCase: sl(),
      updateCurrencyUseCase: sl(),
    ),
  );

  sl.registerFactory(
    () => BackupBloc(
      createBackupUseCase: sl(),
      restoreBackupUseCase: sl(),
      getBackupHistoryUseCase: sl(),
      deleteBackupUseCase: sl(),
      getBackupSettingsUseCase: sl(),
      updateBackupSettingsUseCase: sl(),
      getStorageInfoUseCase: sl(),
    ),
  );

  sl.registerFactory(() => AnalyticsBloc(getAnalyticsUseCase: sl()));
}
