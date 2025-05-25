part of 'like_cubit.dart';

@freezed
class LikeState with _$LikeState {
  const factory LikeState.initial() = _Initial;
  const factory LikeState.like() = _Like;
  const factory LikeState.unlike() = _unlike;
}
