
import 'package:flutter/material.dart';
import 'package:soulee/src/features/feed/domain/post_dummy_data.dart';

class SandboxPage extends StatelessWidget {
  const SandboxPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextButton(
          onPressed: () async {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Dummy posts uploaded!')));
            // AuthRepository().signUp(email: "alam.saifivna@gmail.com", password: "123456", dob: DateTime(2019));
          },
          child: Text("Press"),
        ),
      ),
    );
  }
}
