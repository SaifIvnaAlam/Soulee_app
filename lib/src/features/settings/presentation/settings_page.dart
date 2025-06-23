import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/l10n/app_localizations.dart';
import 'package:soulee/src/features/Locale/application/locale_cubit.dart';
import 'package:soulee/src/features/Locale/application/locale_state.dart';
import 'package:soulee/src/features/Locale/domain/models/locale_model.dart';

class SettingsPage extends StatelessWidget {
  static const String route = 'settings_page';

  const SettingsPage({super.key});

  static final supportedLocales = [
    {'name': 'English', 'locale': LocaleModel(languageCode: 'en', countryCode: 'US')},
    {'name': 'हिंदी', 'locale': LocaleModel(languageCode: 'hi', countryCode: 'IN')},
    {'name': 'বাংলা', 'locale': LocaleModel(languageCode: 'bn', countryCode: 'BN')},
    {'name': 'Deutsch', 'locale': LocaleModel(languageCode: 'de', countryCode: 'DE')},
  ];

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context);
    if (appLocalizations == null) {
      return const Scaffold(body: Center(child: Text('Localization not available')));
    }

    return Scaffold(
      appBar: AppBar(title: Text(appLocalizations.settings)),
      body: BlocBuilder<LocaleCubit, LocaleState>(
        builder: (context, state) {
          final currentLocale = state is LocaleLoadSuccess ? state.locale : null;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(appLocalizations.changeLanguage, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 24),
              ...supportedLocales.map((localeData) {
                final locale = localeData['locale'] as LocaleModel;
                final languageName = localeData['name'] as String;

                return RadioListTile<String>(
                  title: Text(languageName),
                  value: locale.languageCode,
                  groupValue: currentLocale?.languageCode,
                  onChanged: (code) {
                    if (code == null) return;

                    final newLocale = supportedLocales
                        .map((e) => e['locale'] as LocaleModel)
                        .firstWhere((e) => e.languageCode == code);
                    context.read<LocaleCubit>().changeLocale(newLocale);
                  },
                );
              }).toList(),
              if (state is LocaleLoadFailure) ...[
                const SizedBox(height: 16),
                Text('Error loading locale: ${state.error}', style: const TextStyle(color: Colors.red)),
              ],
            ],
          );
        },
      ),
    );
  }
}
