import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soulee/l10n/app_localizations.dart';
import 'package:soulee/src/core/utility/components/app_locales.dart';
import 'package:soulee/src/features/Locale/application/locale_cubit.dart';
import 'package:soulee/src/features/Locale/application/locale_state.dart';
import 'package:soulee/src/features/settings/components/profile_picture_privacy_selector.dart';

class SettingsPage extends StatelessWidget {
  static const String route = 'settings_page';

  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context);
    if (appLocalizations == null) {
      return const Scaffold(body: Center(child: Text('Localization not available')));
    }

    const ProfilePicturePrivacy currentPrivacySetting = ProfilePicturePrivacy.public;

    return Scaffold(
      appBar: AppBar(title: Text(appLocalizations.settings)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// Profile Picture Privacy Selector
            ProfilePicturePrivacySelector(
              initialPrivacy: currentPrivacySetting,
              onPrivacySelected: (privacy) {
                final String privacyTitle;
                switch (privacy) {
                  case ProfilePicturePrivacy.public:
                    privacyTitle = appLocalizations.public;
                    break;
                  case ProfilePicturePrivacy.knots:
                    privacyTitle = appLocalizations.knots;
                    break;
                  case ProfilePicturePrivacy.onlyMe:
                    privacyTitle = appLocalizations.onlyMe;
                    break;
                }

                final snackBarMessage = '${appLocalizations.privacyUpdatedTo} $privacyTitle';
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(SnackBar(content: Text(snackBarMessage)));
              },
            ),

            SizedBox(height: 30.h),

            /// Locale Selector
            Expanded(
              child: BlocBuilder<LocaleCubit, LocaleState>(
                builder: (context, state) {
                  final currentLocale = state is LocaleLoadSuccess ? state.locale : null;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(appLocalizations.changeLanguage, style: Theme.of(context).textTheme.headlineSmall),
                      SizedBox(height: 16),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            isExpanded: true,
                            value: currentLocale?.languageCode,
                            icon: const Icon(Icons.arrow_drop_down),
                            items:
                                AppLocales.supportedLocales.map((locale) {
                                  final code = locale.languageCode;
                                  final name = AppLocales.getDisplayName(code);
                                  return DropdownMenuItem<String>(value: code, child: Text(name));
                                }).toList(),
                            onChanged: (selectedCode) {
                              if (selectedCode == null) return;
                              final newLocale = AppLocales.supportedLocales.firstWhere(
                                (l) => l.languageCode == selectedCode,
                              );
                              context.read<LocaleCubit>().changeLocale(newLocale);
                            },
                          ),
                        ),
                      ),

                      if (state is LocaleLoadFailure) ...[
                        SizedBox(height: 16),
                        Text('Error loading locale: ${state.error}', style: TextStyle(color: Colors.red)),
                      ],
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
