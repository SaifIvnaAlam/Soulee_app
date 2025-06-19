part of 'profile_search_cubit.dart';

@freezed
class ProfileSearchState with _$ProfileSearchState {
  const factory ProfileSearchState.loading() = _Loading;
  const factory ProfileSearchState.loaded({
    required Userx user,
    required IndividualProfile? individualProfile,
    required BusinessProfile? businessProfile,
    required ContentCreatorProfile? contentCreatorProfile,
    required ProfessionalProfile? professionalProfile,
    @Default(false) bool personalInformationEdited,
  }) = _Loaded;
  const factory ProfileSearchState.error(String e) = _Error;
}
