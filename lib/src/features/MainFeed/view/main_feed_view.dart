



import 'package:flutter/material.dart';
import 'package:soulee/src/features/MainFeed/domain/dummy_data.dart';

import '../../components/post_card.dart';
import '../../models/media_model.dart';

class MainFeed extends StatefulWidget {
  const MainFeed({super.key});

  @override
  State<MainFeed> createState() => _MainFeedState();
}

class _MainFeedState extends State<MainFeed> {
  final List<Map<String, dynamic>> _posts = [];

  @override
  void initState() {
    super.initState();
    // Add sample posts
    _posts.addAll(mainfeedDummyData);
  }

  void _addNewPost(Map<String, dynamic> post) {
    setState(() {
      _posts.insert(0, post);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView.builder(
        // padding: const EdgeInsets.all(12),
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemCount: _posts.length,
        itemBuilder:
            (context, index) => Column(
              children: [
                PostCard(
                  // text: _posts[index]['text'],
                  // mediaItems: _posts[index]['media'],
                  // tags: List<String>.from(_posts[index]['tags']),
                  // timestamp: _posts[index]['timestamp'],
                  // user: _posts[index]['user'],
                ),
                Divider(),
              ],
        ),
      ),
    );
  }
}