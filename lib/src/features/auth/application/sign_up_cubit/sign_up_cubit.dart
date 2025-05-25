import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soulee/src/features/auth/domain/interface/i_auth_repository.dart';
import 'package:soulee/src/features/auth/domain/models/user.dart';

part 'sign_up_state.dart';
part 'sign_up_cubit.freezed.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit(this._authRepository) : super(SignUpState.intial());

  final IAuthRepository _authRepository;

  Future<void> signUp({
    required String email,
    required String password,
    required String dob,
    required String gender,
    required String name,
    String? phoneNumber,
    File? imageFile,
    required String deviceId,
  }) async {
    emit(SignUpState.loading());

    bool result = await _authRepository.signUp(
      dob: dob,
      gender: gender,
      email: email,
      password: password,
      name: name,
      userType: UserType.individual,
      phoneNumber: phoneNumber,
      imageFile: imageFile,
      deviceId: deviceId,
    );
    if (result == true) {
      emit(SignUpState.sucess());
    } else {
      emit(SignUpState.error());
    }
  }
}
