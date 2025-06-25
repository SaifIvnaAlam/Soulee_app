import 'package:flutter/material.dart';
import 'package:soulee/src/core/helpers/hive_helper.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/utility/components/app_locales.dart';
import 'package:soulee/src/features/Locale/application/locale_cubit.dart';
import 'package:soulee/src/features/Locale/application/locale_state.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});
  static const String route = 'welcome_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(
                'assets/images/wave.png',
                fit: BoxFit.cover,
                width: double.infinity,
                alignment: Alignment.topCenter,
              ),
              SafeArea(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset('assets/images/soulee.png', height: 80),
                    Image.asset('assets/images/onboard01.png', width: double.infinity, height: 310, fit: BoxFit.fill),
                    Text(
                      "Find your desired knots.",
                      style: TextStyle(
                        fontSize: 17,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        height: 1.29,
                        letterSpacing: -0.41,
                        color: Colors.black45,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: () async {
                            await HiveHelper.setFirstTimeComplete();
                            context.goNamed(GetStarted.route);
                          },
                          child: Text(
                            "Skip",
                            style: TextStyle(
                              color: const Color(0xFF898989),
                              fontSize: 16,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            context.goNamed(OnBoardingPage.route);
                          },
                          style: ElevatedButton.styleFrom(
                            shape: CircleBorder(),
                            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                            backgroundColor: const Color(0xFFFF675C),
                          ),
                          child: Icon(Icons.navigate_next, color: Colors.white),
                        ),
                      ],
                    ),
                    SizedBox.shrink(),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            top: 16,
            right: 16,
            child: SafeArea(
              child: BlocBuilder<LocaleCubit, LocaleState>(
                builder: (context, state) {
                  final currentCode = state is LocaleLoadSuccess ? state.locale.languageCode : 'en';
                  return DropdownButton<String>(
                    value: currentCode,
                    icon: Icon(Icons.language, color: Colors.black),
                    underline: const SizedBox(),
                    items:
                        AppLocales.supportedLocales.map((locale) {
                          return DropdownMenuItem<String>(
                            value: locale.languageCode,
                            child: Text(
                              AppLocales.getDisplayName(locale.languageCode),
                              style: TextStyle(color: Colors.black),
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
          ),
        ],
      ),
    );
  }
}
