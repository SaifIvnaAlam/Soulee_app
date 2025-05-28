part of 'like_cubit.dart';

@freezed
class LikeState with _$LikeState {
  const factory LikeState.initial({@Default(0) int count, String? reaction}) =
      _Initial;

  const factory LikeState.updated({required int count, String? reaction}) =
      _Updated;
}
