import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soulee/src/features/auth/domain/models/user.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';

part 'profile_state.dart';
part 'profile_cubit.freezed.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._authRepository) : super(ProfileState.loading());

  final AuthRepository _authRepository;
  Future<void> getUserInfo() async {
    var result = await _authRepository.getCurrentUserData();
    if (result != null) {
      emit(ProfileState.loaded(result));
    } else {
      emit(ProfileState.error("Something went wrong!!"));
    }
  }
}
