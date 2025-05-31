import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/features/auth/presentation/account_type_page.dart';
import 'package:soulee/src/features/auth/presentation/components/app_back_button.dart';
import 'package:soulee/src/features/auth/presentation/reset_password_page.dart';
import 'package:soulee/src/features/auth/application/sign_in_cubit/sign_in_cubit.dart';
import 'package:soulee/src/features/auth/presentation/components/sign_up_button.dart';
import 'package:soulee/src/features/NavPage/view/nav_wrapper_page.dart';

class SigninPage extends StatelessWidget {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool rememberMe = false;

  SigninPage({super.key});
  static String route = "sign_in_page";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 60),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            const SizedBox(height: 40),
            _buildFormSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppBackButton(isSwapColor: true),
          SizedBox(height: 20),
          Text(
            'Welcome Back 👋',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            'Hello again, you\'ve been missed!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormSection(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildToggleBar(context),
          const SizedBox(height: 24),
          _buildLabel('Email'),
          Container(
            height: 46,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFEDF1F3)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x3DE4E5E7),
                  blurRadius: 2,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: TextField(
              controller: emailController,
              decoration: InputDecoration(
                hintText: 'Enter your E-Mail',
                contentPadding: const EdgeInsets.symmetric(horizontal: 14),
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildLabel('Password'),
          Container(
            height: 46,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFEDF1F3)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x3DE4E5E7),
                  blurRadius: 2,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                hintText: 'Enter your password',

                contentPadding: const EdgeInsets.symmetric(horizontal: 14),
                border: InputBorder.none,
                suffixIcon: const Icon(
                  Icons.visibility_off,
                  color: Colors.grey,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildOptionsRow(context),
          const SizedBox(height: 24),
          BlocListener<SignInCubit, SignInState>(
            listener: (context, state) {
              state.map(
                initial: (_) {},
                loading: (_) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Signing in...')),
                  );
                },
                success: (_) {
                  context.goNamed(NavWrapperPage.route);
                },
                error: (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(e.message ?? 'Signin failed')),
                  );
                },
              );
            },
            child: RoundedMaterialButton(
              onTap: () {
                final email = emailController.text.trim();
                final password = passwordController.text;

                final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");

                if (email.isNotEmpty && password.isNotEmpty) {
                  if (emailRegex.hasMatch(email)) {
                    context.read<SignInCubit>().signIn(
                      email: email,
                      password: password,
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please enter a valid email address'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please fill in both email and password'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                }
              },
              text: 'Sign in',
            ),
          ),
          const SizedBox(height: 24),
          _buildDivider(),
          const SizedBox(height: 24),
          _buildSocialButton(
            'assets/images/google.png',
            'Continue with Google',
          ),
          const SizedBox(height: 16),
          _buildSocialButton(
            null,
            'Continue with Apple',
            icon: const Icon(Icons.apple, size: 24),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleBar(BuildContext context) {
    return Container(
      height: 36,
      decoration: BoxDecoration(
        color: const Color(0xFFF5F6F9),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: const Color(0x7FEFF0F6)),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x3DE4E5E7),
                    blurRadius: 2,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              child: const Center(
                child: Text(
                  'Log In',
                  style: TextStyle(
                    color: Color(0xFF232447),
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AccountTypePage()),
                );
              },
              child: Center(
                child: Text(
                  'Sign Up',
                  style: TextStyle(
                    color: const Color(0xFF7D7D91),
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFF6C7278),
        fontSize: 12,
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildOptionsRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const Text(
              'Remember me',
              style: TextStyle(
                color: Color(0xFF6C7278),
                fontSize: 12,
                fontFamily: 'Poppins',
              ),
            ),
          ],
        ),
        TextButton(
          onPressed: () {
            context.pushNamed(ResetPasswordPage.route);
          },
          child: const Text(
            'ForgotPassword?',
            style: TextStyle(
              color: Color(0xFF6C7278),
              fontSize: 12,
              fontFamily: 'Poppins',
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return const Row(
      children: [
        Expanded(child: Divider()),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Or',
            style: TextStyle(
              color: Color(0xFF6C7278),
              fontSize: 12,
              fontFamily: 'Poppins',
            ),
          ),
        ),
        Expanded(child: Divider()),
      ],
    );
  }

  Widget _buildSocialButton(String? imagePath, String text, {Icon? icon}) {
    return OutlinedButton(
      onPressed: () {
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(builder: (context) => HomePage()),
        // );
      },
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 48),
        side: const BorderSide(color: Color(0xFFEFF0F6)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (imagePath != null)
            Image.asset(imagePath, height: 24, width: 24)
          else if (icon != null)
            icon,
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              color: Color(0xFF232447),
              fontSize: 14,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
