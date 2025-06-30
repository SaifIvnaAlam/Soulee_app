import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';
import 'package:soulee/src/features/feed/domain/models/audio_model.dart';
import 'package:soulee/src/features/feed/infrastructure/audio_repository.dart';

part 'create_audio_state.dart';
part 'create_audio_cubit.freezed.dart';

class CreateAudioCubit extends Cubit<CreateAudioState> {
  CreateAudioCubit(this._audioRepository) : super(CreateAudioState.initial());
  final AudioRepository _audioRepository;

  Future<void> createAudio(AudioModel audio) async {
    emit(CreateAudioState.loadding());
    var result = await AuthRepository().getCurrentUserData();
    if (result != null) {
      // var postedby = PostedBy(id: result.uuid, name: result.name, imageUrl: result.imageUrl);
      var create = await _audioRepository.createAudio(audio);
      if (create) {
        emit(CreateAudioState.success());
      } else {
        emit(CreateAudioState.error('Failed to upload audio.'));
      }
    }
  }
}
