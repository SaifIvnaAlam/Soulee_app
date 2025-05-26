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
    String? dob,
    required String name,
    required UserType userType,
    String? phoneNumber,
    File? imageFile,
    required String deviceId,
    String? currentAddress,
    //individual
    String? gender,
    String? homeAddress,
    //business
    String? ownerName,
    String? regiNumber,
    //content creator
    String? foundingDate,
    String? category,
    int? teamCount,
    String? creatorGender,
    //professional
    String? availability,
    String? designation,
    String? professional,
    String? company,
    String? industry,
  }) async {
    emit(SignUpState.loading());

    bool result = await _authRepository.signUp(
      dob: dob,
      gender: gender,
      email: email,
      password: password,
      name: name,
      userType: userType,
      phoneNumber: phoneNumber,
      imageFile: imageFile,
      deviceId: deviceId,
      homeAddress: homeAddress,
      currentAddress: currentAddress,
      ownerName: ownerName,
      regiNumber: regiNumber,
      foundingDate: foundingDate,
      category: category,
      teamCount: teamCount,
      creatorGender: creatorGender,
      availability: availability,
      designation: designation,
      professional: professional,
      company: company,
      industry: industry,
    );
    if (result == true) {
      emit(SignUpState.sucess());
    } else {
      emit(SignUpState.error());
    }
  }
}
