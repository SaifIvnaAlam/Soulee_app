import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soulee/src/core/helpers/firebase_helper.dart';
import 'package:soulee/src/features/auth/domain/models/individual_profile.dart';
import 'package:soulee/src/features/auth/domain/models/user.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';

part 'profile_state.dart';
part 'profile_cubit.freezed.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._authRepository) : super(ProfileState.loading()) {
    getUserInfo();
  }

  final AuthRepository _authRepository;
  Future<void> getUserInfo() async {
    final user = await _authRepository.getCurrentUserData();
    if (user == null) {
      emit(ProfileState.error("Something went wrong!!"));
      return;
    }

    final individualProfile = await _authRepository.getIndividualUserData(refId: user.refid);
    // if (individualProfile == null) {
    //   emit(ProfileState.error("Failed to fetch individual profile."));
    //   return;
    // }

    emit(ProfileState.loaded(user: user, individual_profile: individualProfile));
  }

  Future<void> getOtherUserInfo(String uuid) async {
    final user = await _authRepository.getUserDataByUuid(uuid);

    if (user == null) {
      emit(ProfileState.error("Something went wrong!!"));
      return;
    }

    final individualProfile = await _authRepository.getIndividualUserData(refId: user.refid);
    if (individualProfile == null) {
      emit(ProfileState.error("Failed to fetch individual profile."));
      return;
    }

    emit(ProfileState.loaded(user: user, individual_profile: individualProfile));
  }

  Future<void> updateUserStatus(UserStatus newStatus) async {
    final currentState = state;
    if (currentState is! _Loaded) return;

    final currentUser = currentState.user;
    final individualProfile = currentState.individual_profile;

    if (currentUser.myStatus == newStatus.name) {
      log('Status already selected.');
      return;
    }

    final updatedUserStatus = currentUser.copyWith(myStatus: newStatus.name);

    // UI update
    emit(ProfileState.loaded(user: updatedUserStatus, individual_profile: individualProfile));

    try {
      final userRef = FirebaseHelper.users.doc(currentUser.uuid);
      await userRef.update({'myStatus': newStatus.name});
      log('STATUS UPDATED');
    } catch (e) {
      // Revert on error
      emit(ProfileState.loaded(user: currentUser, individual_profile: individualProfile));
      log('Failed to update user status: $e');
    }
  }

  void markAsEdited(bool value) {
    final currentState = state;
    if (currentState is _Loaded) {
      emit(currentState.copyWith(personalInformationEdited: value));
    }
  }
}
