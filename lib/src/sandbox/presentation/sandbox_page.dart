import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';

class SandboxPage extends StatelessWidget {
  const SandboxPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextButton(
          onPressed: () {
            // AuthRepository().signUp(email: "alam.saifivna@gmail.com", password: "123456", dob: DateTime(2019));
          },
          child: Text("Press"),
        ),
      ),
    );
  }
}
