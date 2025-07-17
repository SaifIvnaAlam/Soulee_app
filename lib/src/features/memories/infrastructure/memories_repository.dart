import 'dart:developer';
import 'dart:io';
import 'package:injectable/injectable.dart';
import 'package:soulee/src/core/helpers/firebase_helper.dart';
import 'package:soulee/src/core/helpers/hive_helper.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';
import 'package:soulee/src/features/feed/domain/models/posted_by.dart';
import 'package:soulee/src/features/feed/domain/models/reaction.dart';
import 'package:soulee/src/features/feed/infrastructure/feed_repository.dart';
import 'package:uuid/uuid.dart';
import '../domain/interface/i_memories_repository.dart';

@LazySingleton(as: IMemoriesRepository)
class MemoriesRepository implements IMemoriesRepository {
  @override
  Future<Post?> createMemory({
    required PostedBy postedBy,
    String? caption,
    required List<File> attachments,
    List<String>? tags,
    PostPrivacy privacy = PostPrivacy.GLOBAL,
    required int timePeriodInHour,
  }) async {
    try {
      var postedByInfo = postedBy;
      final memoryId = const Uuid().v4();
      String refId = await Uuid().v4();

      List<String> attachmentUrls = [];
      if (attachments.isNotEmpty) {
        attachmentUrls = await FeedRepository().uploadPostAttachments(attachments: attachments, postId: memoryId);
      }

      final memory = Post(
        refId: refId,
        privacy: privacy,
        id: memoryId,
        postedBy: postedByInfo,
        postedAt: DateTime.now().toIso8601String(),
        caption: caption,
        attachment: attachmentUrls,
        reactionCount: 0,
        commentCount: 0,
        tags: tags ?? [],
        timePeriodInHour: timePeriodInHour,
      );
      await FirebaseHelper.memories.doc(memoryId).set(memory.toJson());

      await FirebaseHelper.currentUserDoc.collection('createdMemories').doc(memory.id).set(memory.toJson());

      return memory;
    } catch (e) {
      print('Error creating memory: $e');
      return null;
    }
  }

  @override
  Future<List<Post>> fetchMemories() async {
    try {
      final memoriesSnapshot = await FirebaseHelper.memories.orderBy('postedAt', descending: true).get();

      final currentUserId = await HiveHelper.getCurrentUserId();
      final memories = <Post>[];

      for (var doc in memoriesSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final memory = Post.fromJson(data);

        final reactionsSnapshot =
            await FirebaseHelper.memories
                .doc(doc.id)
                .collection('reactions')
                .where('reactedBy', isEqualTo: currentUserId)
                .get();

        if (reactionsSnapshot.docs.isNotEmpty) {
          final reactionReactId = reactionsSnapshot.docs.first.data()['react'];

          final userReaction = reactions.firstWhere(
            (r) => r.id == reactionReactId,
            orElse: () => Reaction(id: 'react-0', icon: '', name: ''),
          );

          memory.currentUserReaction = userReaction;
        }

        memories.add(memory);
        log('Successfully fetched ${memories.length} memories for the main feed.');
      }
      inspect(memories);
      return memories;
    } catch (e) {
      log('Error fetching memories: $e');
      return [];
    }
  }
}
