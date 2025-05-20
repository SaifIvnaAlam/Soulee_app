
import 'package:flutter/material.dart';
import 'package:soulee/src/features/feed/domain/post_dummy_data.dart';
import 'package:soulee/src/features/feed/infrastructure/feed_repository.dart';

class SandboxPage extends StatelessWidget {
  const SandboxPage({super.key});
static const String route = 'sand_box_page';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextButton(
          onPressed: () async {
            // FeedRepository().uploadDummyPosts(dummyPosts);
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Dummy posts uploaded!')));
            // AuthRepository().signUp(email: "alam.saifivna@gmail.com", password: "123456", dob: DateTime(2019));
          },
          child: Text("Press"),
        ),
      ),
    );
  }
}
