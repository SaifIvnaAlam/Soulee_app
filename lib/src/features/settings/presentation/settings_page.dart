import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soulee/l10n/app_localizations.dart';
import 'package:soulee/src/core/utility/components/app_locales.dart';
import 'package:soulee/src/features/Locale/application/locale_cubit.dart';
import 'package:soulee/src/features/Locale/application/locale_state.dart';
import 'package:soulee/src/features/settings/application/profile_pic_privacy_cubit.dart';
import 'package:soulee/src/features/settings/components/profile_picture_privacy_selector.dart';
import '../../auth/domain/models/user.dart';

class SettingsPage extends StatefulWidget {
  static const String route = 'settings_page';

  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _isDialogOpen = false;
  bool _privacyChanged = false;
  ProfilePicturePrivacy? _currentPrivacy;
  ProfilePicturePrivacy? _previousPrivacy;

  @override
  void initState() {
    super.initState();
    context.read<ProfilePicPrivacyCubit>().loadPrivacy();
  }

  void _handlePrivacyChange(ProfilePicturePrivacy newPrivacy) {
    if (newPrivacy == _currentPrivacy) return;

    _previousPrivacy = _currentPrivacy;
    setState(() {
      _currentPrivacy = newPrivacy;
      _privacyChanged = true;
    });

    context.read<ProfilePicPrivacyCubit>().updatePrivacy(newPrivacy);
  }

  void _closeDialogIfOpen() {
    if (_isDialogOpen) {
      Navigator.of(context).pop();
      _isDialogOpen = false;
    }
  }

  void _showLoadingDialog() {
    if (!_isDialogOpen) {
      _isDialogOpen = true;
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const Center(child: CircularProgressIndicator()),
      );
    }
  }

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
            BlocConsumer<ProfilePicPrivacyCubit, ProfilePicPrivacyState>(
              listener: (context, state) {
                state.whenOrNull(
                  loading: _showLoadingDialog,
                  success: (privacy, _) {
                    _closeDialogIfOpen();
                    _currentPrivacy = privacy;
                    _previousPrivacy = null;

                    if (_privacyChanged) {
                      final title = _getPrivacyTitle(appLocalizations, privacy);
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(SnackBar(content: Text('${appLocalizations.privacyUpdatedTo} $title')));
                      _privacyChanged = false;
                    }
                  },
                  error: (msg) {
                    _closeDialogIfOpen();

                    if (_previousPrivacy != null) {
                      setState(() => _currentPrivacy = _previousPrivacy);
                      _previousPrivacy = null;
                    }

                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(SnackBar(content: Text(msg)));
                  },
                );
              },
              builder: (context, state) {
                final isIndividual = state.maybeWhen(
                  success: (_, userType) => userType == UserType.individual,
                  orElse: () => false,
                );

                if (!isIndividual || _currentPrivacy == null) {
                  return const SizedBox.shrink();
                }

                return ProfilePicturePrivacySelector(
                  initialPrivacy: _currentPrivacy!,
                  onPrivacySelected: _handlePrivacyChange,
                );
              },
            ),

            SizedBox(height: 30.h),

            Expanded(child: _buildLocaleSelector(appLocalizations)),
          ],
        ),
      ),
    );
  }

  Widget _buildLocaleSelector(AppLocalizations localizations) {
    return BlocBuilder<LocaleCubit, LocaleState>(
      builder: (context, state) {
        final currentLocale = state is LocaleLoadSuccess ? state.locale : null;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(localizations.changeLanguage, style: Theme.of(context).textTheme.headlineSmall),
            SizedBox(height: 16.h),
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
                    final newLocale = AppLocales.supportedLocales.firstWhere((l) => l.languageCode == selectedCode);
                    context.read<LocaleCubit>().changeLocale(newLocale);
                  },
                ),
              ),
            ),
            if (state is LocaleLoadFailure)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text('Error loading locale: ${state.error}', style: const TextStyle(color: Colors.red)),
              ),
          ],
        );
      },
    );
  }

  String _getPrivacyTitle(AppLocalizations localizations, ProfilePicturePrivacy privacy) {
    switch (privacy) {
      case ProfilePicturePrivacy.public:
        return localizations.public;
      case ProfilePicturePrivacy.knots:
        return localizations.knots;
      case ProfilePicturePrivacy.onlyMe:
        return localizations.onlyMe;
    }
  }
}
