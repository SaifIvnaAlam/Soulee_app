import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:soulee/src/core/helpers/firebase_helper.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';
import 'package:soulee/src/features/feed/domain/interface/i_feed_repository.dart';
import 'package:soulee/src/features/feed/domain/models/comment.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';
import 'package:uuid/uuid.dart';
import 'package:firebase_storage/firebase_storage.dart';



class FeedRepository implements IFeedRepository {
  final firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;


  @override
  Future<List<Post>> fetchPosts() async {
    try {
      final snapshot = await FirebaseHelper.posts.get();
      final postList = snapshot.docs.map((doc) => Post.fromJson(doc.data() as Map<String, dynamic>)).toList();
      inspect(postList);
      for (var post in postList) {
        log(post.attachment.toString());
      }
      return postList;
    } catch (e) {
      log('Error fetching posts: $e');
      return [];
      
    }
  }


  @override
  Future<bool> createPost({
    required PostedBy postedBy,
    String? caption,
    List<File>? attachments,
    List<String>? tags,
  }) async {
    try {
      final postId = const Uuid().v4();
      final List<String> attachmentUrls = [];
      if (attachments != null && attachments.isNotEmpty) {
        for (File file in attachments) {
          final String extension = file.path.split('.').last;
          final String fileType = extension.toLowerCase();

          final fileRef = _storage.ref().child('posts/$postId/${DateTime.now().millisecondsSinceEpoch}.$fileType');

          final uploadTask = await fileRef.putFile(file);
          final url = await uploadTask.ref.getDownloadURL();
          attachmentUrls.add(url);
        }
      }

      final post = Post(
        id: postId,
        postedBy: postedBy,
        postedAt: DateTime.now().toIso8601String(),
        caption: caption,
        attachment: attachmentUrls,
        flowers: [],
        comments: [],
        tags: tags ?? [],
      );

      await firestore.collection('posts').doc(postId).set(post.toJson());

      return true;
    } catch (e) {
      print('Error creating post: $e');
      return false;
    }
  }

  Future<bool> addCommentToPost({required String postId, required String commentText}) async {
    try {
      final commentId = const Uuid().v4();
      var currentUser = await AuthRepository().getCurrentUserData();
      final comment = Comment(
        postId: postId,
        id: commentId,
        text: commentText,
        userId: currentUser!.uuid,
        userName: currentUser.name,
        userProfileUrl: currentUser.imageUrl,
        createdAt: DateTime.now(),
      );

      final postRef = FirebaseHelper.posts.doc(postId);
      final commentsRef = postRef.collection('comments').doc(commentId);
      await commentsRef.set(comment.toMap());
      return true;
    } catch (e, stack) {
      log('Failed to add comment', error: e, stackTrace: stack);
      return false;
    }
  }

  Future<List<Comment>> fetchCommentsForPost(String postId) async {
    try {
      final snapshot =
          await FirebaseHelper.posts.doc(postId).collection('comments').orderBy('createdAt', descending: false).get();

      return snapshot.docs.map((doc) => Comment.fromMap(doc.data())).toList();
    } catch (e) {
      throw Exception('Failed to fetch comments: $e');
    }
  }

  Future<bool> likePost(String postId) async {
    try {
      final currentUser = await AuthRepository().getCurrentUserData();
      if (currentUser == null) return false;

      final postRef = FirebaseHelper.posts.doc(postId);
      final postSnapshot = await postRef.get();

      if (!postSnapshot.exists) return false;

      final data = postSnapshot.data() as Map<String, dynamic>;
      final List<dynamic> currentLikes = data['flowers'] ?? [];

      if (currentLikes.contains(currentUser.uuid)) {
        // Unlike
        await postRef.update({
          'flowers': FieldValue.arrayRemove([currentUser.uuid]),
        });
      } else {
        // Like
        await postRef.update({
          'flowers': FieldValue.arrayUnion([currentUser.uuid]),
        });
      }
      return true;
    } catch (e, stack) {
      log('Error liking post: $e', stackTrace: stack);
      return false;
    }
  }
 
}
