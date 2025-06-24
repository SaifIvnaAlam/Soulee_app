import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/l10n/app_localizations.dart';
import 'package:soulee/src/core/utility/components/app_locales.dart';
import 'package:soulee/src/features/Locale/application/locale_cubit.dart';
import 'package:soulee/src/features/Locale/application/locale_state.dart';

class SettingsPage extends StatelessWidget {
  static const String route = 'settings_page';

  const SettingsPage({super.key});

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
              ...AppLocales.supportedLocales.map((locale) {
                final languageCode = locale.languageCode;
                final languageName = AppLocales.getDisplayName(languageCode);

                return RadioListTile<String>(
                  title: Text(languageName),
                  value: languageCode,
                  groupValue: currentLocale?.languageCode,
                  onChanged: (code) {
                    if (code == null) return;

                    final newLocale = AppLocales.supportedLocales.firstWhere((l) => l.languageCode == code);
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
