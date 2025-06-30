import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';
import 'package:soulee/src/features/feed/domain/models/posted_by.dart';
import 'package:soulee/src/features/feed/infrastructure/audio_repository.dart';

part 'create_audio_state.dart';
part 'create_audio_cubit.freezed.dart';

class CreateAudioCubit extends Cubit<CreateAudioState> {
  CreateAudioCubit(this._audioRepository) : super(CreateAudioState.initial());
  final AudioRepository _audioRepository;

  Future<void> createAudio({
    required String title,
    required String artist,
    required String audioType,
    required File audioFile,
    required File coverImageFile,
  }) async {
    emit(CreateAudioState.loadding());
    var result = await AuthRepository().getCurrentUserData();
    if (result != null) {
      var postedby = PostedBy(id: result.uuid, name: result.name, imageUrl: result.imageUrl);
      var create = await _audioRepository.createAudio(
        postedBy: postedby,
        title: title,
        artist: artist,
        audioType: audioType,
        audioFile: audioFile,
        coverImageFile: coverImageFile,
      );
      if (create) {
        emit(CreateAudioState.success());
      } else {
        emit(CreateAudioState.error('Failed to upload audio.'));
      }
    }
  }
}
