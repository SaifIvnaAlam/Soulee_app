import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soulee/src/features/feed/infrastructure/feed_repository.dart';

part 'like_state.dart';
part 'like_cubit.freezed.dart';

class LikeCubit extends Cubit<LikeState> {
  LikeCubit() : super(LikeState.initial());

  Future<void> reactPost(String postId, String reactName) async {
    var result = await FeedRepository().reactPost(postId, reactName);
    if (result) {
      emit(LikeState.like());
    } else {
      emit(LikeState.unlike());
    }
  }
}
