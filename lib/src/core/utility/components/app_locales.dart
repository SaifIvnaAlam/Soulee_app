import 'package:soulee/src/features/Locale/domain/models/locale_model.dart';

enum SupportedAppLocale { english, hindi, bengali, german }

class AppLocales {
  static final List<LocaleModel> supportedLocales = [
    LocaleModel(languageCode: 'en', countryCode: 'US'),
    LocaleModel(languageCode: 'bn', countryCode: 'BN'),
    LocaleModel(languageCode: 'hi', countryCode: 'IN'),
    LocaleModel(languageCode: 'ne', countryCode: 'NE'),
    LocaleModel(languageCode: 'de', countryCode: 'DE'),
  ];

  static String getDisplayName(String languageCode) {
    switch (languageCode) {
      case 'en':
        return 'English';
      case 'bn':
        return 'বাংলা';
      case 'hi':
        return 'हिंदी';
      case 'ne':
        return 'नेपाली';
      case 'de':
        return 'Deutsch';
      default:
        return languageCode.toUpperCase();
    }
  }
}
