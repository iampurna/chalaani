import 'package:equatable/equatable.dart';

class SettingsEntity extends Equatable {
  final String currentTheme;
  final String currentCurrency;
  final String currentLanguage;
  final String numberingFormat;
  final String defaultTerms;
  final String taxRate;

  const SettingsEntity({
    required this.currentTheme,
    required this.currentCurrency,
    required this.currentLanguage,
    required this.numberingFormat,
    required this.defaultTerms,
    required this.taxRate,
  });

  @override
  List<Object?> get props => [
    currentTheme,
    currentCurrency,
    currentLanguage,
    numberingFormat,
    defaultTerms,
    taxRate,
  ];
}
