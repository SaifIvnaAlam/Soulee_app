import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/features/MainFeed/view/main_feed_view.dart';
import 'package:soulee/src/features/NavPage/view/nav_view.dart';
import 'package:soulee/src/features/auth/application/sign_up_cubit/sign_up_cubit.dart';
import 'package:soulee/src/features/auth/presentation/components/sign_up_button.dart';
import 'log_in.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();

  final _emailController = TextEditingController();

  final _passwordController = TextEditingController();

  final _confirmPasswordController = TextEditingController();

  DateTime? selectedDate;

  void _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    bool obscurePassword = true;
    bool obscureConfirmPassword = true;
    return BlocListener<SignUpCubit, SignUpState>(
      listener: (context, state) {
        state.map(
          intial: (_) {},
          loading: (_) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text("Signing up..."), duration: Duration(seconds: 1)));
          },
          sucess: (_) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text("Signup successful!"), backgroundColor: Colors.green));
            Future.delayed(const Duration(seconds: 1), () {
              Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => NavPageView()));
            });
          },
          error: (_) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text("Something went wrong"), backgroundColor: Colors.red));
          },
        );
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Stack(
              children: [
                // BlocBuilder<SignUpCubit, SignUpState>(
                //   builder: (context, state) {
                //     return state.map(
                //       intial: (_) => const SizedBox.shrink(), // Nothing on initial
                //       loading: (_) => const Center(child: CircularProgressIndicator()),
                //       sucess: (_) {
                //         WidgetsBinding.instance.addPostFrameCallback((_) {
                //           Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const HomePage()));
                //         });
                //         return const Center(child: Text("Signup successful!"));
                //       },
                //       error: (_) => const Center(child: Text("Something went wrong")),
                //     );
                //   },
                // ),
                Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildBackButton(context),
                      const SizedBox(height: 32),
                      _buildTitle(),
                      const SizedBox(height: 32),
                      _buildTextField(
                        controller: _nameController,
                        label: 'Full Name',
                        hintText: 'Enter your full name',
                      ),
                      const SizedBox(height: 16),
                      _buildTextField(
                        controller: _emailController,
                        label: 'Email',
                        hintText: 'Enter your email',
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Birth of date',
                        style: TextStyle(
                          color: Color(0xFF6C7278),
                          fontSize: 12,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      InkWell(
                        onTap: () => _selectDate(context),
                        child: Container(
                          height: 46,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFFEDF1F3)),
                            boxShadow: const [BoxShadow(color: Color(0x3DE4E5E7), blurRadius: 2, offset: Offset(0, 1))],
                          ),
                          child: Row(
                            children: [
                              Text(
                                selectedDate != null
                                    ? '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
                                    : 'Select your birth date',

                                style: TextStyle(
                                  color: selectedDate != null ? const Color(0xFF1A1C1E) : const Color(0xFF6C7278),
                                  fontSize: 14,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              const Spacer(),
                              const Icon(Icons.calendar_today_outlined, color: Color(0xFF6C7278), size: 16),
                            ],
                          ),
                        ),
                      ),
                      // _buildDatePicker(context, selectedDate),
                      const SizedBox(height: 16),
                      _buildTextField(
                        controller: _passwordController,
                        label: 'Set Password',
                        hintText: 'Enter your password',
                        obscureText: obscurePassword,
                        suffixIcon: _buildVisibilityToggle(obscurePassword, false),
                      ),
                      const SizedBox(height: 16),
                      _buildTextField(
                        controller: _confirmPasswordController,
                        label: 'Re-Password',
                        hintText: 'Re-enter your password',
                        obscureText: obscureConfirmPassword,
                        suffixIcon: _buildVisibilityToggle(obscureConfirmPassword, true),
                      ),
                      const SizedBox(height: 32),
                      SignUpButton(
                        onTap: () {
                          log(selectedDate.toString());

                          context.read<SignUpCubit>().signUp(
                            email: _emailController.text,
                            password: _passwordController.text,
                            dob: selectedDate!,
                            name: _nameController.text,
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      _buildLoginRedirect(context),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: const BoxDecoration(color: Color(0xFFFF675C), shape: BoxShape.circle),
      child: IconButton(
        padding: EdgeInsets.zero,
        icon: const Icon(Icons.navigate_before, color: Colors.white, size: 18),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  Widget _buildTitle() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Sign up',
          style: TextStyle(
            color: Color(0xFF1A1C1E),
            fontSize: 32,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w700,
            height: 1.30,
            letterSpacing: -0.64,
          ),
        ),
        Text(
          'Create an account to continue!',
          style: TextStyle(
            color: Color(0xFF6C7278),
            fontSize: 12,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w500,
            height: 1.40,
            letterSpacing: -0.12,
          ),
        ),
      ],
    );
  }

  // Widget _buildDatePicker(BuildContext context, DateTime? selectedDate) {
  Widget _buildVisibilityToggle(bool obscure, bool isConfirm) {
    return IconButton(
      icon: Icon(obscure ? Icons.visibility_off : Icons.visibility, color: const Color(0xFF6C7278), size: 16),
      onPressed: () {},
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hintText,
    bool obscureText = false,
    TextInputType? keyboardType,
    Widget? suffixIcon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF6C7278),
            fontSize: 12,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w500,
            height: 1.60,
            letterSpacing: -0.24,
          ),
        ),
        const SizedBox(height: 2),
        Container(
          height: 46,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFEDF1F3)),
            boxShadow: const [BoxShadow(color: Color(0x3DE4E5E7), blurRadius: 2, offset: Offset(0, 1))],
          ),
          child: TextFormField(
            controller: controller,
            obscureText: obscureText,
            keyboardType: keyboardType,
            style: const TextStyle(
              color: Color(0xFF1A1C1E),
              fontSize: 14,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
              height: 1.40,
              letterSpacing: -0.14,
            ),
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: const TextStyle(
                color: Color(0xFF6C7278),
                fontSize: 14,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400,
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 14),
              border: InputBorder.none,
              suffixIcon: suffixIcon,
            ),
            validator: (value) => value == null || value.isEmpty ? 'This field is required' : null,
          ),
        ),
      ],
    );
  }

  Widget _buildLoginRedirect(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Already have an account? ',
          style: TextStyle(color: Color(0xFF6C7278), fontSize: 12, fontFamily: 'Poppins', fontWeight: FontWeight.w500),
        ),
        GestureDetector(
          onTap: () {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LogIn()));
          },
          child: const Text(
            'Login',
            style: TextStyle(
              color: Color(0xFFFF675C),
              fontSize: 12,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
