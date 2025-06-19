import 'package:flutter/material.dart';
import 'package:soulee/src/core/utility/app_colors.dart';

class BuildTextField extends StatelessWidget {
  const BuildTextField({super.key, required this.label, required this.controller, this.icon, this.readOnly = true});

  final String label;
  final TextEditingController controller;
  final IconData? icon;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          readOnly: readOnly,
          decoration: InputDecoration(
            prefixIcon: icon != null ? Icon(icon) : null,
            hintText: label,
            filled: true,
            fillColor: AppColors.gray200,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.black),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.primaryColor),
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
