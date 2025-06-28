import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';
import 'package:soulee/src/features/feed/domain/interface/i_feed_repository.dart';
import 'package:soulee/src/features/feed/domain/models/posted_by.dart';

part 'create_post_state.dart';
part 'create_post_cubit.freezed.dart';

class CreatePostCubit extends Cubit<CreatePostState> {
  CreatePostCubit(this._iFeedRepository) : super(CreatePostState.initial());
  final IFeedRepository _iFeedRepository;

  Future<void> createPost({
    required String caption,
    List<File>? attachments,
    List<String>? tags,
    bool isVideo = false,
    bool isAudio = false,
  }) async {
    emit(CreatePostState.loadding());
    var result = await AuthRepository().getCurrentUserData();
    if (result != null) {
      var postedby = PostedBy(id: result.uuid, name: result.name, imageUrl: result.imageUrl);
      var create = await _iFeedRepository.createPost(
        postedBy: postedby,
        attachments: attachments,
        caption: caption,
        isVideo: isVideo,
        isAudio: isAudio,
      );
      if (create) {
        emit(CreatePostState.success());
      } else {
        emit(CreatePostState.error());
      }
    }
  }
}
