
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soulee/src/core/domain/error.dart';
import 'package:soulee/src/features/auth/domain/models/user.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';

part 'other_user_profile_state.dart';
part 'other_user_profile_cubit.freezed.dart';

class OtherUserProfileCubit extends Cubit<OtherUserProfileState> {
  OtherUserProfileCubit(this._authRepository) : super(OtherUserProfileState.loading());

  final AuthRepository _authRepository;

  Future<void> getOtherUserInfo(String uuid) async {
    final user = await _authRepository.getUserDataByUuid(uuid);

    if (user == null) {
      emit(OtherUserProfileState.error(ErrorModel(status: '404', errorText: 'User not found')));
      return;
    }
    emit(OtherUserProfileState.loaded(user: user));
  }
}
