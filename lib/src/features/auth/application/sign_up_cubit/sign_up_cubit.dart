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
    required DateTime dob,
    required String name,
  }) async {
    emit(SignUpState.sucess());

    bool result = await _authRepository.signUp(
      dob: dob,
      email: email,
      password: password,
      name: name,
      userType: UserType.individual,
    );
    if (result == true) {
      emit(SignUpState.sucess());
    } else {
      emit(SignUpState.error());
    }
  }
}
