import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soulee/src/features/auth/domain/interface/i_auth_repository.dart';
import 'package:soulee/src/features/auth/domain/models/signup_dto.dart';

part 'sign_up_state.dart';
part 'sign_up_cubit.freezed.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit(this._authRepository) : super(SignUpState.intial());

  final IAuthRepository _authRepository;

  Future<void> signUp({required SignupDto dto}) async {
    emit(SignUpState.loading());

    bool result = await _authRepository.signUp(signupDto: dto);
    if (result == true) {
      emit(SignUpState.sucess());
    } else {
      emit(SignUpState.error());
    }
  }
}
