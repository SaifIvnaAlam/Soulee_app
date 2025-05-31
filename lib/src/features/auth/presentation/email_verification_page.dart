import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/auth/presentation/components/app_app_bar.dart';
import 'package:soulee/src/features/auth/presentation/components/sign_up_button.dart';
import 'package:soulee/src/features/auth/presentation/sign_in_page.dart';

class EmailVerificationPage extends StatelessWidget {
  const EmailVerificationPage({super.key});

  static const String route = 'email_verification_page';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBar(title: 'E-Mail Verification'),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: SvgPicture.asset(
                Assets.emailVerificationSvg,
                width: 100,
                height: 100,
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(height: 20),
            Text(
              "verification link has been sent to your email",
              style: AppTextStyles.bodyPeragraphGray,
            ),
            SizedBox(height: 50),
            RoundedMaterialButton(
              onTap: () {
                context.pushReplacementNamed(SigninPage.route);
              },
              text: "Sign in",
            ),
            SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Text(
                      'Didn’t got the link?',
                      style: TextStyle(
                        color: Color(0xFF6C7278),
                        fontSize: 14,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'Resend',
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 12,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
