import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:soulee/src/core/helpers/firebase_helper.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';
import 'package:soulee/src/features/feed/domain/interface/i_feed_repository.dart';
import 'package:soulee/src/features/feed/domain/models/comment.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';
import 'package:soulee/src/features/feed/domain/models/reaction.dart';
import 'package:uuid/uuid.dart';
import 'package:firebase_storage/firebase_storage.dart';

class FeedRepository implements IFeedRepository {
  final firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  @override
  Future<List<Post>> fetchPosts() async {
    try {
      final snapshot =
          await FirebaseHelper.posts
              .orderBy('postedAt', descending: true)
              .get();
      final postList =
          snapshot.docs
              .map((doc) => Post.fromJson(doc.data() as Map<String, dynamic>))
              .toList();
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

          final fileRef = _storage.ref().child(
            'posts/$postId/${DateTime.now().millisecondsSinceEpoch}.$fileType',
          );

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
        reactionCount: 0,
        commentCount: 0,
        tags: tags ?? [],
      );

      await firestore.collection('posts').doc(postId).set(post.toJson());

      return true;
    } catch (e) {
      print('Error creating post: $e');
      return false;
    }
  }

  Future<bool> addCommentToPost({
    required String postId,
    required String commentText,
  }) async {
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
          await FirebaseHelper.posts
              .doc(postId)
              .collection('comments')
              .orderBy('createdAt', descending: false)
              .get();

      return snapshot.docs.map((doc) => Comment.fromMap(doc.data())).toList();
    } catch (e) {
      throw Exception('Failed to fetch comments: $e');
    }
  }

  Future<bool> reactPost(String postId, String reactName) async {
    try {
      final currentUser = await AuthRepository().getCurrentUserData();
      if (currentUser == null) return false;

      final postRef = FirebaseHelper.posts.doc(postId);
      final postSnapshot = await postRef.get();
      final data = postSnapshot.data() as Map<String, dynamic>;

      final List<dynamic> postReactions = List.from(data['reactions'] ?? []);
      final reactionsCollection = postRef.collection('reactions');

      final existingReactionQuery =
          await reactionsCollection
              .where('reactedBy', isEqualTo: currentUser.uuid)
              .get();

      int reactionCount = data['reactionCount'] ?? 0;

      if (postReactions.contains(currentUser.uuid)) {
        // Unlike
        postReactions.remove(currentUser.uuid);
        reactionCount = (reactionCount > 0) ? reactionCount - 1 : 0;
        await postRef.update({
          'reactions': postReactions,
          'reactionCount': reactionCount,
        });

        for (final doc in existingReactionQuery.docs) {
          await doc.reference.delete();
        }
        return false;
      } else {
        // Like
        final reactionId = const Uuid().v4();
        final reactPost = Reaction(
          id: reactionId,
          icon: '',
          name: reactName,
          reactedBy: currentUser.uuid,
        );

        final reactionRef = postRef.collection('reactions').doc(reactionId);
        await reactionRef.set(reactPost.toMap());

        postReactions.add(currentUser.uuid);
        reactionCount++;

        await postRef.update({
          'reactions': postReactions,
          'reactionCount': reactionCount,
        });

        await reactionsCollection.doc(reactionId).set(reactPost.toMap());
        return true;
      }
    } catch (e, stack) {
      log('Error liking post: $e', stackTrace: stack);
      return false;
    }
  }
}
