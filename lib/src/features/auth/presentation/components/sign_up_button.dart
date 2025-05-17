import 'dart:developer';

import 'package:flutter/material.dart';

class SignUpButton extends StatelessWidget {
  SignUpButton({super.key, required this.onTap});

  VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: ElevatedButton(
        // onPressed: () {
        //   if (_formKey.currentState!.validate()) {
        //     log("Sign up button Pressed");
        //   }
        // },
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFF675C),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
        ),
        child: const Text(
          'Sign up',
          style: TextStyle(color: Colors.white, fontSize: 14, fontFamily: 'Poppins', fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
