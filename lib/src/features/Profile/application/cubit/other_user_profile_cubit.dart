import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soulee/src/core/helpers/firebase_helper.dart';
import 'package:soulee/src/features/auth/domain/models/individual_profile.dart';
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
      emit(OtherUserProfileState.error("Something went wrong!!"));
      return;
    }

    // final individualProfile = await _authRepository.getIndividualUserData(refId: user.refid);
    // if (individualProfile == null) {
    //   emit(OtherUserProfileState.error("Failed to fetch individual profile."));
    //   return;
    // }

    // emit(OtherUserProfileState.loaded(user: user, individual_profile: individualProfile));
    emit(OtherUserProfileState.loaded(user: user));
  }
}
