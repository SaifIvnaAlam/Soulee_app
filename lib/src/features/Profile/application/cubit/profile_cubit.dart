import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soulee/src/core/helpers/firebase_helper.dart';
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

  Future<void> updateUserStatus(UserStatus newStatus) async {
    final currentState = state;
    if (currentState is! _Loaded) return;

    final currentUser = currentState.user;

    if (currentUser.myStatus == newStatus.name) {
      log('Status already selected.');
      return;
    }

    final updatedUserStatus = currentUser.copyWith(myStatus: newStatus.name);

    emit(ProfileState.loaded(updatedUserStatus));

    try {
      final userRef = FirebaseHelper.users.doc(currentUser.uuid);
      await userRef.update({'myStatus': newStatus.name});
      log('STATUS UPDATED');
    } catch (e) {
      // error: revert ui
      emit(ProfileState.loaded(currentUser));
      log('Failed to update user status: $e');
    }
  }
}
