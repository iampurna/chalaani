import '../../domain/entities/settings_entity.dart';

class SettingsModel extends SettingsEntity {
  final String currentTheme;

  final String currentCurrency;

  final String currentLanguage;

  final String numberingFormat;

  final String defaultTerms;

  final String taxRate;

  SettingsModel({
    required this.currentTheme,
    required this.currentCurrency,
    required this.currentLanguage,
    required this.numberingFormat,
    required this.defaultTerms,
    required this.taxRate,
  }) : super(
         currentTheme: currentTheme,
         currentCurrency: currentCurrency,
         currentLanguage: currentLanguage,
         numberingFormat: numberingFormat,
         defaultTerms: defaultTerms,
         taxRate: taxRate,
       );

  factory SettingsModel.fromJson(Map<String, dynamic> json) {
    return SettingsModel(
      currentTheme: json['currentTheme'] as String,
      currentCurrency: json['currentCurrency'] as String,
      currentLanguage: json['currentLanguage'] as String,
      numberingFormat: json['numberingFormat'] as String,
      defaultTerms: json['defaultTerms'] as String,
      taxRate: json['taxRate'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'currentTheme': currentTheme,
      'currentCurrency': currentCurrency,
      'currentLanguage': currentLanguage,
      'numberingFormat': numberingFormat,
      'defaultTerms': defaultTerms,
      'taxRate': taxRate,
    };
  }

  factory SettingsModel.fromEntity(SettingsEntity entity) {
    return SettingsModel(
      currentTheme: entity.currentTheme,
      currentCurrency: entity.currentCurrency,
      currentLanguage: entity.currentLanguage,
      numberingFormat: entity.numberingFormat,
      defaultTerms: entity.defaultTerms,
      taxRate: entity.taxRate,
    );
  }

  SettingsEntity toEntity() => this;
}
