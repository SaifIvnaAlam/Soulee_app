import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/components/app_locales.dart';
import 'package:soulee/src/features/Locale/application/locale_cubit.dart';
import 'package:soulee/src/features/Locale/application/locale_state.dart';
import 'package:soulee/src/features/auth/presentation/account_type_page.dart';
import 'package:soulee/src/features/auth/presentation/sign_in_page.dart';
import 'package:soulee/l10n/app_localizations.dart';

class GetStarted extends StatelessWidget {
  const GetStarted({super.key});

  static const Color primaryColor = Color(0xFFFF675C);
  static const Color secondaryTextColor = Color(0xFF898989);
  static const Color textColor = Color(0xFF131313);
  static const double topContentOffset = 0.35;
  static const EdgeInsets horizontalPadding = EdgeInsets.symmetric(horizontal: 32);

  static String route = 'get_started_page';
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final appLocalizations = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background color
          Container(color: Colors.white),

          // Top red wave background
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              'assets/images/wave.png',
              fit: BoxFit.cover,
              width: double.infinity,
              alignment: Alignment.topCenter,
            ),
          ),

          // Main content
          SafeArea(
            child: Stack(
              children: [
                // Language Dropdown
                Positioned(
                  top: 16,
                  right: 16,
                  child: BlocBuilder<LocaleCubit, LocaleState>(
                    builder: (context, state) {
                      final currentCode = state is LocaleLoadSuccess ? state.locale.languageCode : 'en';
                      return DropdownButton<String>(
                        value: currentCode,
                        icon: Icon(Icons.language, color: AppColors.black),
                        underline: const SizedBox(),
                        items:
                            AppLocales.supportedLocales.map((locale) {
                              return DropdownMenuItem<String>(
                                value: locale.languageCode,
                                child: Text(
                                  AppLocales.getDisplayName(locale.languageCode),
                                  style: TextStyle(color: AppColors.black),
                                ),
                              );
                            }).toList(),
                        onChanged: (code) {
                          if (code == null) return;
                          final newLocale = AppLocales.supportedLocales.firstWhere((e) => e.languageCode == code);
                          context.read<LocaleCubit>().changeLocale(newLocale);
                        },
                      );
                    },
                  ),
                ),

                // Main content
                Positioned(
                  top: screenHeight * topContentOffset,
                  left: 0,
                  right: 0,
                  child: Padding(
                    padding: horizontalPadding,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset('assets/images/soulee.png', height: 72, fit: BoxFit.contain),
                        const SizedBox(height: 32),
                        Text(
                          appLocalizations.theBestAppForConnectsWithYourKnots,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: secondaryTextColor,
                            fontSize: 22,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            height: 1.3,
                            letterSpacing: -0.41,
                          ),
                        ),
                        const SizedBox(height: 64),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              context.pushNamed(SigninPage.route);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                              padding: const EdgeInsets.symmetric(vertical: 18),
                              elevation: 2,
                              shadowColor: primaryColor.withOpacity(0.3),
                            ),
                            child: Text(
                              appLocalizations.signIn,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),
                        GestureDetector(
                          onTap: () {
                            context.pushNamed(AccountTypePage.route);
                          },
                          child: Text(
                            appLocalizations.createAnAccount,
                            style: const TextStyle(
                              color: textColor,
                              fontSize: 15,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
