part of 'other_user_profile_cubit.dart';

@freezed
class OtherUserProfileState with _$OtherUserProfileState {
  const factory OtherUserProfileState.loading() = _Loading;
  const factory OtherUserProfileState.loaded({
    required Userx user,
    // required IndividualProfile? individual_profile,
    @Default(false) bool personalInformationEdited,
  }) = _Loaded;
  const factory OtherUserProfileState.error(String e) = _Error;
}
