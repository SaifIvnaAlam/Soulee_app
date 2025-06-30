import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';
import 'package:soulee/src/features/feed/domain/interface/i_feed_repository.dart';
import 'package:soulee/src/features/feed/domain/models/audio_model.dart';
import 'package:soulee/src/features/feed/domain/models/posted_by.dart';

part 'create_audio_state.dart';
part 'create_audio_cubit.freezed.dart';

class CreateAudioCubit extends Cubit<CreateAudioState> {
  CreateAudioCubit(this._iFeedRepository) : super(CreateAudioState.initial());
  final IFeedRepository _iFeedRepository;

  Future<void> createAudio(AudioModel audio) async {
    // emit(CreateAudioState.loadding());
    // var result = await AuthRepository().getCurrentUserData();
    // if (result != null) {
    //   var postedby = PostedBy(id: result.uuid, name: result.name, imageUrl: result.imageUrl);
    //   var create = await _iFeedRepository.createPost(
    //     postedBy: postedby,
    //     attachments: attachments,
    //     caption: caption,
    //     isVideo: isVideo,
    //     isAudio: isAudio,
    //   );
    //   if (create) {
    //     emit(CreateAudioState.success());
    //   } else {fsf
    //     emit(CreateAudioState.error('Failed to upload audio.'));
    //   }
    // }
  }
}
