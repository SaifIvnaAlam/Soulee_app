import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:soulee/src/core/helpers/firebase_helper.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';
import 'package:soulee/src/features/feed/domain/interface/i_feed_repository.dart';
import 'package:soulee/src/features/feed/domain/models/comment.dart';
import 'package:soulee/src/features/feed/domain/models/hive_post.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';
import 'package:soulee/src/features/feed/domain/models/reaction.dart';
import 'package:uuid/uuid.dart';
import 'package:firebase_storage/firebase_storage.dart';

class FeedRepository implements IFeedRepository {
  final firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  @override
  Future<List<Post>> getPostsFromHive() async {
    final box = await Hive.openBox<HivePost>('posts');
    final posts = box.values.map((e) => e.toPost()).toList();

    posts.sort((a, b) => b.postedAt.compareTo(a.postedAt));

    return posts;
  }

  @override
  Future<List<Post>> fetchPosts() async {
    try {
      final postSnapshot =
          await FirebaseHelper.posts
              .orderBy('postedAt', descending: true)
              .get();

      final currentUser = await AuthRepository().getCurrentUserData();
      final postList = <Post>[];

      for (var doc in postSnapshot.docs) {
        final postData = doc.data() as Map<String, dynamic>;
        final post = Post.fromJson(postData);

        final reactionsSnapshot =
            await FirebaseHelper.posts
                .doc(doc.id)
                .collection('reactions')
                .where('reactedBy', isEqualTo: currentUser!.uuid)
                .get();

        if (reactionsSnapshot.docs.isNotEmpty) {
          final reactionReactId = reactionsSnapshot.docs.first.data()['react'];

          final userReaction = reactions.firstWhere(
            (r) => r.id == reactionReactId,
            orElse: () => Reaction(id: 'react-0', icon: '', name: ''),
          );

          post.currentUserReaction = userReaction;
        }

        postList.add(post);
      }

      // Cache to Hive
      final postBox = await Hive.openBox<HivePost>('posts');
      await postBox.clear(); // Clear previous cache
      for (var post in postList) {
        await postBox.put(post.id, HivePost.fromPost(post));
      }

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
      await postRef.update({'commentCount': FieldValue.increment(1)});
      return true;
    } catch (e, stack) {
      log('Failed to add comment', error: e, stackTrace: stack);
      return false;
    }
  }

  Future<List<Comment>> fetchCommentsForPost(String postId) async {
    try {
      final postRef = FirebaseHelper.posts.doc(postId);
      final snapshot =
          await postRef
              .collection('comments')
              .orderBy('createdAt', descending: false)
              .get();

      final currentUser = await AuthRepository().getCurrentUserData();
      final commentList = <Comment>[];

      for (var doc in snapshot.docs) {
        final postData = doc.data();
        final post = Comment.fromMap(postData);

        final reactionsSnapshot =
            await postRef
                .collection('comments')
                .doc(doc.id)
                .collection('reactions')
                .where('reactedBy', isEqualTo: currentUser!.uuid)
                .get();

        if (reactionsSnapshot.docs.isNotEmpty) {
          final reactionReactId = reactionsSnapshot.docs.first.data()['react'];

          final userReaction = reactions.firstWhere(
            (r) => r.id == reactionReactId,
            orElse: () => Reaction(id: 'react-0', icon: '', name: ''),
          );

          post.currentUserReaction = userReaction;
        }

        commentList.add(post);
      }

      return commentList;
      // return snapshot.docs.map((doc) => Comment.fromMap(doc.data())).toList();
    } catch (e) {
      throw Exception('Failed to fetch comments: $e');
    }
  }

  Future<ReactionResult?> reactPost(String postId, String? reactId) async {
    try {
      final currentUser = await AuthRepository().getCurrentUserData();
      if (currentUser == null) return null;

      final postRef = FirebaseHelper.posts.doc(postId);
      final postSnapshot = await postRef.get();
      final data = postSnapshot.data() as Map<String, dynamic>;

      final reactionsCollection = postRef.collection('reactions');
      int reactionCount = data['reactionCount'] ?? 0;

      final existingReactionQuery =
          await reactionsCollection
              .where('reactedBy', isEqualTo: currentUser.uuid)
              .limit(1)
              .get();

      if (existingReactionQuery.docs.isNotEmpty) {
        final existingDoc = existingReactionQuery.docs.first;
        final existingData = existingDoc.data();
        final existingReaction = existingData['react'];

        if (reactId == null || reactId == existingReaction) {
          //Remove reaction
          reactionCount = (reactionCount > 0) ? reactionCount - 1 : 0;
          await existingDoc.reference.delete();
          await postRef.update({'reactionCount': FieldValue.increment(-1)});
          log('REACT REMOVED');
          return ReactionResult(count: reactionCount, reactionName: null);
        } else {
          //Update reaction
          await existingDoc.reference.update({'react': reactId});
          log('REACT UPDATED');
          return ReactionResult(count: reactionCount, reactionName: reactId);
        }
      } else if (reactId != null) {
        //Add reaction
        final reactionId = const Uuid().v4();
        final reactPost = Reaction(
          id: reactionId,
          icon: '',
          name: reactId,
          reactedBy: currentUser.uuid,
        );

        await reactionsCollection.doc(reactionId).set(reactPost.toMap());
        await postRef.update({'reactionCount': FieldValue.increment(1)});
        log('REACTED');
        return ReactionResult(count: reactionCount + 1, reactionName: reactId);
      }

      return ReactionResult(count: reactionCount, reactionName: null);
    } catch (e, stack) {
      log('Error liking post: $e', stackTrace: stack);
      return null;
    }
  }
}
