part of 'profile_cubit.dart';

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState.loading() = _Loading;
  const factory ProfileState.loaded(Userx user) = _Loaded;
  const factory ProfileState.error(String e) = _Error;
}
