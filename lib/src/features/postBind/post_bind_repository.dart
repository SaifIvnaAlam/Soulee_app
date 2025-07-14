import 'dart:developer';
import 'package:soulee/src/core/helpers/firebase_helper.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/features/feed/infrastructure/feed_repository.dart';

class PostBindRepository {
  Future<Post?> fetchRequestedBindPost({required String postId, required String bindedPostId}) async {
    try {
      log('Fetching requested bind post: $bindedPostId from original post: $postId');

      // 1. Create a reference to the specific document in the subcollection.
      final docRef = FirebaseHelper.posts.doc(bindedPostId).collection('requestedBindPost').doc(postId);

      // 2. Get the document snapshot.
      final doc = await docRef.get();

      // 3. Check if the document exists.
      if (!doc.exists) {
        log('Requested bind post with ID $bindedPostId does not exist.');
        return null;
      }

      // 4. Parse the data and return the Post object.
      final data = doc.data() as Map<String, dynamic>;
      final post = Post.fromJson(data);

      if (post.bindedPostId != null && post.bindedPostId!.isNotEmpty) {
        final bindedPostData = await FeedRepository().fetchPostById(post.bindedPostId!);
        if (bindedPostData != null) {
          post.bindedPost = bindedPostData;
        }
      }

      // Note: We are not fetching reactions here as this is just retrieving
      // the raw data of the requested post.

      return post;
    } catch (e) {
      log("Error fetching requested bind post: $e");
      return null;
    }
  }
}
