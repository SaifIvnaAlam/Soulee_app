import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soulee/src/features/feed/infrastructure/feed_repository.dart';

part 'like_state.dart';
part 'like_cubit.freezed.dart';

class LikeCubit extends Cubit<LikeState> {
  LikeCubit({int initialCount = 0, String? initialReaction})
    : super(LikeState.initial(count: initialCount, reaction: initialReaction));

  void updateFromExternal(int newCount, String? newReactionId) {
    if (state.count != newCount || state.reaction != newReactionId) {
      emit(LikeState.updated(count: newCount, reaction: newReactionId));
    }
  }

  Future<int> reactPost({required String postId, String? reactId, required notificationRecieverId}) async {
    final prevState = state;

    final isRemoving = (state.reaction != null && (reactId == null || reactId == state.reaction));
    final isUpdating = (state.reaction != null && reactId != null && reactId != state.reaction);
    final isAdding = (state.reaction == null && reactId != null);

    // UI update instantly
    if (isRemoving) {
      emit(state.copyWith(count: (state.count > 0 ? state.count - 1 : 0), reaction: null));
    } else if (isUpdating) {
      emit(state.copyWith(reaction: reactId));
    } else if (isAdding) {
      emit(state.copyWith(count: state.count + 1, reaction: reactId));
    }

    // Backend update
    final result = await FeedRepository().reactPost(
      postId: postId,
      reactId: reactId,
      notificationRecieverId: notificationRecieverId,
    );

    if (result != null) {
      emit(LikeState.updated(count: result.count, reaction: result.reactionName));
      return result.count;
    } else {
      // Error: revert UI update
      emit(prevState);
      log('Reaction update failed. UI reverted.');
      return prevState.count;
    }
  }
}
