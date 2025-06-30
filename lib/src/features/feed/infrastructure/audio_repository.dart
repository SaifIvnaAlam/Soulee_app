import 'dart:developer';

import 'package:soulee/src/core/helpers/firebase_helper.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';
import 'package:soulee/src/features/feed/domain/models/audio_model.dart';
import 'package:soulee/src/features/feed/domain/models/reaction.dart';
import 'package:uuid/uuid.dart';

class AudioRepository {
  Future<bool> createAudio(AudioModel audio) async {
    try {
      final audioId = const Uuid().v4();
      // String refId = await Uuid().v4();

      // final post = Post(
      //   refId: refId,
      //   isVideo: isVideo,
      //   isAudio: isAudio,
      //   id: postId,
      //   postedBy: postedByInfo,
      //   postedAt: DateTime.now().toIso8601String(),
      //   caption: caption,
      //   attachment: attachmentUrls,
      //   reactionCount: 0,
      //   commentCount: 0,
      //   tags: tags ?? [],
      // );
      await FirebaseHelper.audios.doc(audioId).set(audio.toMap());

      await FirebaseHelper.currentUserDoc.collection("audios").doc(audioId).set(audio.toMap());

      return true;
    } catch (e) {
      print('Error creating audio: $e');
      return false;
    }
  }

  Future<List<AudioModel>> fetchAudios() async {
    try {
      final audioSnapshot = await FirebaseHelper.audios.orderBy('uploadedAt', descending: true).get();

      final currentUser = await AuthRepository().getCurrentUserData();
      final audioList = <AudioModel>[];

      for (var doc in audioSnapshot.docs) {
        final postData = doc.data() as Map<String, dynamic>;
        final audio = AudioModel.fromMap(postData);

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

          audio.currentUserReaction = userReaction;
        }

        audioList.add(audio);
      }
      inspect(audioList);
      return audioList;
    } catch (e) {
      log('Error fetching audios: $e');
      return [];
    }
  }
}
