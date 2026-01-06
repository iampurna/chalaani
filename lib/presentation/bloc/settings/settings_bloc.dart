import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/settings/get_settings_usecase.dart';
import '../../../domain/usecases/settings/update_currency_usecase.dart';
import '../../../domain/usecases/settings/update_theme_usecase.dart';
import './settings_event.dart';
import './settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final GetSettingsUseCase getSettingsUseCase;
  final UpdateThemeUseCase updateThemeUseCase;
  final UpdateCurrencyUseCase updateCurrencyUseCase;

  SettingsBloc({
    required this.getSettingsUseCase,
    required this.updateThemeUseCase,
    required this.updateCurrencyUseCase,
  }) : super(SettingsInitial()) {
    on<LoadSettings>(_onLoadSettings);
    on<UpdateTheme>(_onUpdateTheme);
    on<UpdateCurrency>(_onUpdateCurrency);
  }

  Future<void> _onLoadSettings(
    LoadSettings event,
    Emitter<SettingsState> emit,
  ) async {
    emit(SettingsLoading());
    try {
      final settings = await getSettingsUseCase();
      emit(SettingsLoaded(settings));
    } catch (e) {
      emit(SettingsError(e.toString()));
    }
  }

  Future<void> _onUpdateTheme(
    UpdateTheme event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await updateThemeUseCase(event.theme);
      emit(const SettingsOperationSuccess('Theme updated successfully'));
      add(LoadSettings());
    } catch (e) {
      emit(SettingsError(e.toString()));
    }
  }

  Future<void> _onUpdateCurrency(
    UpdateCurrency event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await updateCurrencyUseCase(event.currency);
      emit(const SettingsOperationSuccess('Currency updated successfully'));
      add(LoadSettings());
    } catch (e) {
      emit(SettingsError(e.toString()));
    }
  }
}
