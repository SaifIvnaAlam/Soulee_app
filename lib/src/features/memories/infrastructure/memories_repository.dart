import 'dart:io';
import 'package:soulee/src/core/helpers/firebase_helper.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';
import 'package:soulee/src/features/feed/domain/models/posted_by.dart';
import 'package:soulee/src/features/feed/infrastructure/feed_repository.dart';
import 'package:uuid/uuid.dart';
import '../domain/interface/i_memories_repository.dart';

class MemoriesRepository implements IMemoriesRepository {
  @override
  Future<Post?> createMemory({
    required PostedBy postedBy,
    String? caption,
    required List<File> attachments,
    List<String>? tags,
    PostPrivacy privacy = PostPrivacy.GLOBAL,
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
  Future<List<Post>> fetchMemories() {
    // TODO: implement fetchMemories
    throw UnimplementedError();
  }
}
