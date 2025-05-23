part of 'create_post_cubit.dart';

@freezed
class CreatePostState with _$CreatePostState {
  const factory CreatePostState.initial() = _Initial;
  const factory CreatePostState.loadding() = _Loading;
  const factory CreatePostState.success() = _Success;
  const factory CreatePostState.error() = _Error;
}
