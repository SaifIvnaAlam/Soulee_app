import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soulee/src/features/feed/infrastructure/feed_repository.dart';

part 'like_state.dart';
part 'like_cubit.freezed.dart';

class LikeCubit extends Cubit<LikeState> {
  LikeCubit({int initialCount = 0, String? initialReaction})
    : super(LikeState.initial(count: initialCount, reaction: initialReaction));

  Future<void> reactPost(String postId, String reactName) async {
    final result = await FeedRepository().reactPost(postId, reactName);
    if (result != null) {
      emit(
        LikeState.updated(count: result.count, reaction: result.reactionName),
      );
    }
  }
}
