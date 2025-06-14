part of 'other_user_profile_cubit.dart';

@freezed
class OtherUserProfileState with _$OtherUserProfileState {
  const factory OtherUserProfileState.loading() = _Loading;
  const factory OtherUserProfileState.loaded({
    required Userx user,
  }) = _Loaded;
  const factory OtherUserProfileState.error(ErrorModel e) = _Error;
}
