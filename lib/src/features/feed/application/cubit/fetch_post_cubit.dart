import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soulee/src/features/feed/domain/interface/i_feed_repository.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';

part 'fetch_post_state.dart';
part 'fetch_post_cubit.freezed.dart';

class FetchPostCubit extends Cubit<FetchPostState> {
  FetchPostCubit(this._feedRepository) : super(FetchPostState.loading());
  final IFeedRepository _feedRepository;

  Future<void> fetchPost() async {
    List<Post> data = await _feedRepository.fetchPosts();
    if (data.isNotEmpty) {
      emit(FetchPostState.loaded(data));
    } else {
      emit(FetchPostState.error());
    }
  }
}
