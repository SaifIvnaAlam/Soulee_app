import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/features/auth/application/obscure_text_cubit/obscure_text_cubit.dart';

class TopLabelTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hintText;
  final TextInputType? keyboardType;
  final bool obscureText;
  final bool readOnly;
  final VoidCallback? onTap;

  const TopLabelTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hintText,
    this.keyboardType,
    this.obscureText = false,
    this.readOnly = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // If this is not a password field, we don't need the cubit or icon.
    if (!obscureText) {
      return _buildTextField(context, isObscured: false);
    }

    // If it is a password field, wrap it with BlocBuilder.
    return BlocBuilder<ObscureTextCubit, bool>(
      builder: (context, isObscured) {
        return _buildTextField(context, isObscured: isObscured);
      },
    );
  }

  Widget _buildTextField(BuildContext context, {required bool isObscured}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w500,
            height: 1.60,
            letterSpacing: -0.24,
          ),
        ),
        const SizedBox(height: 5),
        TextFormField(
          controller: controller,
          readOnly: readOnly,
          onTap: onTap,
          obscureText: isObscured, // State is controlled by the cubit
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: const TextStyle(
              color: Color(0xFF6C7278),
              fontSize: 14,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
            ),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFEDF1F3)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFEDF1F3)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 1.5),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            suffixIcon:
                obscureText
                    ? GestureDetector(
                      // On tap down, call the cubit to show the password
                      onTapDown: (_) => context.read<ObscureTextCubit>().makePasswordVisible(),
                      // On tap up/cancel, call the cubit to hide it again
                      onTapUp: (_) => context.read<ObscureTextCubit>().makePasswordObscured(),
                      onTapCancel: () => context.read<ObscureTextCubit>().makePasswordObscured(),
                      child: Icon(
                        isObscured ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                        color: Colors.grey,
                      ),
                    )
                    : null,
          ),
        ),
      ],
    );
  }
}
