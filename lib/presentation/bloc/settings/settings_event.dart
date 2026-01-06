import 'package:equatable/equatable.dart';

abstract class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object?> get props => [];
}

class LoadSettings extends SettingsEvent {}

class UpdateTheme extends SettingsEvent {
  final String theme;

  const UpdateTheme(this.theme);

  @override
  List<Object?> get props => [theme];
}

class UpdateCurrency extends SettingsEvent {
  final String currency;

  const UpdateCurrency(this.currency);

  @override
  List<Object?> get props => [currency];
}

class UpdateLanguage extends SettingsEvent {
  final String language;

  const UpdateLanguage(this.language);

  @override
  List<Object?> get props => [language];
}
