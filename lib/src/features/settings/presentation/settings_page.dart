import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soulee/l10n/app_localizations.dart';
import 'package:soulee/src/core/utility/components/app_locales.dart';
import 'package:soulee/src/features/Locale/application/locale_cubit.dart';
import 'package:soulee/src/features/Locale/application/locale_state.dart';
import 'package:soulee/src/features/settings/application/settings_cubit.dart';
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

    return Scaffold(
      appBar: AppBar(title: Text(appLocalizations.settings)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Picture Privacy Selector
            BlocConsumer<SettingsCubit, SettingsState>(
              listener: (context, state) {
                state.whenOrNull(
                  loading:
                      () => showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (_) => const Center(child: CircularProgressIndicator()),
                      ),
                  success: (privacy) {
                    Navigator.of(context).pop(); // dismiss loader
                    final titleMapping = {
                      ProfilePicturePrivacy.public: appLocalizations.public,
                      ProfilePicturePrivacy.knots: appLocalizations.knots,
                      ProfilePicturePrivacy.onlyMe: appLocalizations.onlyMe,
                    };
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(content: Text('${appLocalizations.privacyUpdatedTo} ${titleMapping[privacy]}')),
                      );
                  },
                  error: (msg) {
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(SnackBar(content: Text(msg)));
                  },
                );
              },
              builder: (context, state) {
                final privacy = state.maybeWhen(
                  success: (privacy) => privacy,
                  orElse: () => ProfilePicturePrivacy.public,
                );

                return ProfilePicturePrivacySelector(
                  initialPrivacy: privacy,
                  onPrivacySelected: (p) => context.read<SettingsCubit>().updatePrivacy(p),
                );
              },
            ),

            SizedBox(height: 30.h),

            // Locale Selector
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
