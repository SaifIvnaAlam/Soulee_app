// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get title => 'Willkommen';

  @override
  String get welcomeMessage => 'Hallo Welt!';

  @override
  String get profile => 'Profil';

  @override
  String get settings => 'Einstellungen';

  @override
  String get privacy => 'Datenschutz';

  @override
  String get support => 'Unterstützung';

  @override
  String get logout => 'Ausloggen';
}
