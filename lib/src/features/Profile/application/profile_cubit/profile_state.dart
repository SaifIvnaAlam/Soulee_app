part of 'profile_cubit.dart';

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState.loading() = _Loading;
  const factory ProfileState.loaded({
    required Userx user,
    required IndividualProfile? individualProfile,
    required BusinessProfile? businessProfile,
    required ContentCreatorProfile? contentCreatorProfile,
    required ProfessionalProfile? professionalProfile,
    @Default(false) bool personalInformationEdited,
  }) = _Loaded;
  const factory ProfileState.error(String e) = _Error;
}
