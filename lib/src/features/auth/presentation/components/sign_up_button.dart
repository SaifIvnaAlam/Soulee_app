import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';

class RoundedMaterialButton extends StatelessWidget {
  RoundedMaterialButton({super.key, required this.onTap, required this.text});

String text;
  VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        
        // onPressed: () {
        //   if (_formKey.currentState!.validate()) {
        //     log("Sign up button Pressed");
        //   }
        // },
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: const Color(0xFFFF675C),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
        ),
        child: Text(text, style: AppTextStyles.buttonText,
        ),
      ),
    );
  }
}
