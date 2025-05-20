import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:soulee/src/core/helpers/firebase_helper.dart';
import 'package:soulee/src/features/feed/domain/interface/i_feed_repository.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';

class FeedRepository implements IFeedRepository {
  final firestore = FirebaseFirestore.instance;

  @override
  Future<List<Post>> fetchPosts() async {
    try {
      final snapshot = await FirebaseHelper.posts.get();
      final postList = snapshot.docs.map((doc) => Post.fromJson(doc.data() as Map<String, dynamic>)).toList();
      inspect(postList);
      return postList;
    } catch (e) {
      log('Error fetching posts: $e');
      return [];
      
    }
  }

  Future<void> uploadDummyPosts(List<Post> posts) async {
    final FirebaseFirestore firestore = FirebaseFirestore.instance;
    final CollectionReference postsRef = firestore.collection('dummy_posts');

    for (final post in posts) {
      try {
        await postsRef.doc(post.id).set(post.toJson());
        print('Uploaded post with id: ${post.id}');
      } catch (e) {
        print('Error uploading post ${post.id}: $e');
      }
    }
  }
}
