import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';
import 'package:soulee/src/core/domain/app_notification.dart';
import 'package:soulee/src/core/helpers/firebase_helper.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/services/notification_services.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';
import 'package:soulee/src/features/feed/domain/interface/i_feed_repository.dart';
import 'package:soulee/src/features/feed/domain/models/comment.dart';
import 'package:soulee/src/features/feed/domain/models/hive_post.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';
import 'package:soulee/src/features/feed/domain/models/posted_by.dart';
import 'package:soulee/src/features/feed/domain/models/reaction.dart';
import 'package:soulee/src/features/feed/domain/models/video_model.dart';
import 'package:uuid/uuid.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:video_compress/video_compress.dart';
import 'package:path/path.dart' as path;

@LazySingleton(as: IFeedRepository)
class FeedRepository implements IFeedRepository {
  final firestore = FirebaseFirestore.instance;
  // final FirebaseStorage _storage = FirebaseStorage.instance;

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
      final postSnapshot = await FirebaseHelper.posts.orderBy('postedAt', descending: true).get();

      final postList = await _processPostSnapshot(postSnapshot);

      final postBox = await Hive.openBox<HivePost>('posts');
      await postBox.clear();

      for (var post in postList) {
        await postBox.put(post.id, HivePost.fromPost(post));
      }

      log('Successfully fetched and cached ${postList.length} posts for the main feed.');
      return postList;
    } catch (e) {
      log('Error fetching posts: $e');
      return [];
    }
  }

  Future<List<Post>> fetchUserPosts(String userId) async {
    try {
      final postSnapshot =
          await FirebaseHelper.users.doc(userId).collection('createdPosts').orderBy('postedAt', descending: true).get();

      final postList = await _processPostSnapshot(postSnapshot);

      log('Successfully fetched ${postList.length} posts for the user $userId');
      return postList;
    } catch (e) {
      log('Error fetching posts: $e');
      return [];
    }
  }

  Future<Post?> fetchPostById(String postId) async {
    try {
      final doc = await FirebaseHelper.posts.doc(postId).get();
      if (!doc.exists) return null;

      final data = doc.data() as Map<String, dynamic>;
      final post = Post.fromJson(data);

      final currentUser = await AuthRepository().getCurrentUserData();

      // Get current user's reaction
      if (currentUser != null) {
        final reactionSnap =
            await FirebaseHelper.posts
                .doc(postId)
                .collection('reactions')
                .where('reactedBy', isEqualTo: currentUser.uuid)
                .limit(1)
                .get();

        if (reactionSnap.docs.isNotEmpty) {
          final reactionId = reactionSnap.docs.first.data()['react'] as String?;
          if (reactionId != null) {
            post.currentUserReaction = reactions.firstWhere((r) => r.id == reactionId, orElse: () => reactions[0]);
          }
        }
      }

      return post;
    } catch (e) {
      log("Error fetching post by ID: $e");
      return null;
    }
  }

  Future<void> updatePostedByInfo({
    required String postId,
    required String newName,
    required String newImageUrl,
  }) async {
    try {
      final postRef = FirebaseHelper.posts.doc(postId);
      await postRef.update({'postedBy.name': newName, 'postedBy.imageUrl': newImageUrl});
      log('Updated postedBy info for post: $postId');
    } catch (e) {
      log('Error updating postedBy info: $e');
    }
  }

  Future<List<Post>> _processPostSnapshot(QuerySnapshot postSnapshot) async {
    final postList = <Post>[];
    final currentUser = await AuthRepository().getCurrentUserData();

    if (currentUser == null) {
      return postSnapshot.docs.map((doc) => Post.fromJson(doc.data() as Map<String, dynamic>)).toList();
    }

    for (var doc in postSnapshot.docs) {
      final postData = doc.data() as Map<String, dynamic>;
      final post = Post.fromJson(postData);

      if (post.bindedPostId != null && post.bindedPostId!.isNotEmpty) {
        final bindedPostData = await fetchPostById(post.bindedPostId!);
        if (bindedPostData != null) {
          post.bindedPost = bindedPostData;
        }
      }

      final reactionsSnapshot =
          await FirebaseHelper.posts
              .doc(doc.id)
              .collection('reactions')
              .where('reactedBy', isEqualTo: currentUser.uuid)
              .limit(1)
              .get();

      if (reactionsSnapshot.docs.isNotEmpty) {
        final reactionId = reactionsSnapshot.docs.first.data()['react'] as String?;
        if (reactionId != null) {
          post.currentUserReaction = reactions.firstWhere((r) => r.id == reactionId, orElse: () => reactions[0]);
        }
      }
      postList.add(post);
    }
    return postList;
  }

  @override
  Future<Post?> createPost({
    required PostedBy postedBy,
    String? caption,
    List<File>? attachments,
    List<String>? tags,
    bool isVideo = false,
    bool isAudio = false,
    PostPrivacy privacy = PostPrivacy.GLOBAL,
    Post? bindedPost,
  }) async {
    try {
      var postedByInfo = postedBy;
      final postId = const Uuid().v4();
      String refId = await Uuid().v4();

      List<String> attachmentUrls = [];
      if (attachments != null && attachments.isNotEmpty) {
        attachmentUrls = await uploadPostAttachments(attachments: attachments, postId: postId);
      }
      final post = Post(
        refId: refId,
        isVideo: isVideo,
        isAudio: isAudio,
        privacy: bindedPost?.privacy ?? privacy,
        id: postId,
        postedBy: postedByInfo,
        postedAt: DateTime.now().toIso8601String(),
        caption: caption,
        attachment: attachmentUrls,
        reactionCount: 0,
        commentCount: 0,
        tags: tags ?? [],
        bindedPostId: bindedPost?.id,
        bindedPost: bindedPost,
      );

      // VIDEO
      if (attachmentUrls.isNotEmpty && isVideo) {
        final video = VideoModel(
          id: refId,
          title: '',
          description: caption ?? "",
          videoUrl: attachmentUrls[0],
          thumbnailUrl: '',
          postedBy: postedByInfo,
          uploadedAt: DateTime.now(),
          viewCount: 0,
          tags: [],
        );
        await FirebaseHelper.videos.doc(refId).set(video.toMap());
        log('Video uploaded');
      }
      // AUDIO
      // if (attachmentUrls.isNotEmpty && isAudio) {
      //   final audio = AudioModel(
      //     id: refId,
      //     title: '',
      //     description: caption ?? "",
      //     type: AudioType.song,
      //     audioUrl: attachmentUrls[0],
      //     coverImageUrl: '',
      //     postedBy: postedByInfo,
      //     uploadedAt: DateTime.now(),
      //     playCount: 0,
      //     tags: [],
      //   );
      //   await FirebaseHelper.audios.doc(refId).set(audio.toMap());
      //   log('Audio uploaded');
      // }

      final mainPostRef = FirebaseHelper.posts.doc(postId);
      final userPostRef = FirebaseHelper.currentUserDoc.collection("createdPosts").doc(post.id);
      if (bindedPost == null) {
        await mainPostRef.set(post.toJson());
        await userPostRef.set(post.toJson());
      } else {
        if (bindedPost.privacy == PostPrivacy.GLOBAL) {
          await mainPostRef.set(post.toJson());
          await userPostRef.set(post.toJson());
        }
        await _bindedPost(bindedPost, post);
      }

      return post;
    } catch (e) {
      print('Error creating post: $e');
      return null;
    }
  }

  Future<void> _bindedPost(Post bindedPost, Post post) async {
    final bindedPostRef = FirebaseHelper.posts.doc(bindedPost.id);
    if (bindedPost.privacy == PostPrivacy.GLOBAL) {
      //bind count++ for binded post
      await bindedPostRef.update({'bindedPostCount': FieldValue.increment(1)});

      //store new post on bindedPost sub-collection
      final bindedPostSubCollectionRef = bindedPostRef.collection('bindedPost').doc(post.id);
      await bindedPostSubCollectionRef.set(post.toJson());
    } else {
      //store new post on requestedBindPost sub-collection
      final requestedBindPostSubCollectionRef = bindedPostRef.collection('requestedBindPost').doc(post.id);
      await requestedBindPostSubCollectionRef.set(post.toJson());
    }

    //notification
    final bool isGlobal = bindedPost.privacy == PostPrivacy.GLOBAL;
    await NotificationServices().sendNotification(
      receiverUid: bindedPost.postedBy.id,
      type: isGlobal ? NotificationType.bindPost : NotificationType.bindPostRequest,
      payload: NotificationPayload(
        title: '${post.postedBy.name} has ${isGlobal ? 'bound your post.' : 'requested to bind your post.'}',
        body: '${bindedPost.caption}',
        image: post.postedBy.imageUrl,
        postId: post.id,
        bindedPostId: bindedPost.id,
      ),
    );
  }

  Future<List<String>> uploadPostAttachments({required List<File> attachments, required String postId}) async {
    final List<String> attachmentUrls = [];
    final FirebaseStorage _storage = FirebaseStorage.instance;

    for (File file in attachments) {
      final String extension = file.path.split('.').last.toLowerCase();
      final bool isVideo = ['mp4', 'mov', 'avi', 'mkv', 'webm'].contains(extension);
      final bool isImage = ['jpg', 'jpeg', 'png', 'mkv', 'webm'].contains(extension);

      late File compressedFile;

      if (isVideo) {
        final info = await VideoCompress.compressVideo(
          file.path,
          quality: VideoQuality.MediumQuality,
          deleteOrigin: false,
        );
        if (info == null || info.file == null) continue;
        compressedFile = info.file!;
      } else if (isImage) {
        final dir = await getTemporaryDirectory();
        final targetPath = path.join(dir.path, "${DateTime.now().millisecondsSinceEpoch}.$extension");

        final result = await FlutterImageCompress.compressAndGetFile(file.absolute.path, targetPath, quality: 80);
        if (result == null) continue;
        compressedFile = File(result.path);
      } else {
        compressedFile = file;
      }

      final String folderPath = isVideo ? 'posts/videos' : 'posts';
      final String fileName = '${DateTime.now().millisecondsSinceEpoch}.$extension';

      final Reference fileRef = _storage.ref().child('$folderPath/$postId/$fileName');

      final UploadTask uploadTask = fileRef.putFile(compressedFile);
      final TaskSnapshot snapshot = await uploadTask.whenComplete(() => {});
      final String downloadUrl = await snapshot.ref.getDownloadURL();

      attachmentUrls.add(downloadUrl);
    }

    return attachmentUrls;
  }

  Future<bool> addCommentToPost({
    required String postId,
    String? commentText,
    String? parentCommentId,
    required String notificationReceiverId,
    required CommentType type,
    String? mediaUrl,
    double? aspectRatio,
  }) async {
    try {
      final commentId = const Uuid().v4();
      var currentUser = await AuthRepository().getCurrentUserData();
      final comment = Comment(
        postId: postId,
        id: commentId,
        type: type,
        text: commentText,
        mediaUrl: mediaUrl,
        aspectRatio: aspectRatio,
        userId: currentUser!.uuid,
        userName: currentUser.name,
        userProfileUrl: currentUser.imageUrl,
        createdAt: DateTime.now(),
        parentId: parentCommentId,
      );

      final postRef = FirebaseHelper.posts.doc(postId);

      final commentsRef = postRef.collection('comments').doc(commentId);

      await commentsRef.set(comment.toMap());
      await postRef.update({'commentCount': FieldValue.increment(1)});
      if (parentCommentId != null) {
        final parentCommentsRef = postRef.collection('comments').doc(parentCommentId);
        await parentCommentsRef.update({'commentCount': FieldValue.increment(1)});
      }

      //Notification
      String notificationBody;
      if (commentText != null && commentText.isNotEmpty) {
        notificationBody = commentText;
      } else if (type == CommentType.gif) {
        notificationBody = 'sent a GIF';
      } else if (type == CommentType.sticker) {
        notificationBody = 'sent a sticker';
      } else {
        notificationBody = 'commented on your post';
      }

      await NotificationServices().sendNotification(
        receiverUid: notificationReceiverId,
        type: NotificationType.comment,
        payload: NotificationPayload(
          title: '${currentUser.name} $notificationBody',
          body: commentText ?? '',
          image: currentUser.imageUrl,
          postId: postId,
        ),
      );
      log(parentCommentId == null ? 'comment posted to $postId' : 'Replied to comment $parentCommentId');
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
              // .where('parentId', isEqualTo: null) //base comments only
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

  Future<ReactionResult?> reactPost({required String postId, String? reactId, required notificationRecieverId}) async {
    try {
      final currentUser = await AuthRepository().getCurrentUserData();
      if (currentUser == null) return null;

      final postRef = FirebaseHelper.posts.doc(postId);
      final postSnapshot = await postRef.get();
      final data = postSnapshot.data() as Map<String, dynamic>;

      final reactionsCollection = postRef.collection('reactions');
      int reactionCount = data['reactionCount'] ?? 0;

      final existingReactionQuery =
          await reactionsCollection.where('reactedBy', isEqualTo: currentUser.uuid).limit(1).get();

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
        final reactPost = Reaction(id: reactionId, icon: '', name: reactId, reactedBy: currentUser.uuid);

        await reactionsCollection.doc(reactionId).set(reactPost.toMap());
        await postRef.update({'reactionCount': FieldValue.increment(1)});
        log('REACTED');
        //Notification
        await NotificationServices().sendNotification(
          receiverUid: notificationRecieverId,
          type: NotificationType.like,
          payload: NotificationPayload(
            title: 'New reaction',
            body: "${currentUser.name} reacted to your post",
            image: currentUser.imageUrl,
          ),
        );
        return ReactionResult(count: reactionCount + 1, reactionName: reactId);
      }

      return ReactionResult(count: reactionCount, reactionName: null);
    } catch (e, stack) {
      log('Error liking post: $e', stackTrace: stack);
      return null;
    }
  }
}
