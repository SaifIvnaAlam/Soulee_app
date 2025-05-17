part of 'sign_up_cubit.dart';

@freezed
class SignUpState with _$SignUpState {
  const factory SignUpState.intial() = _Initial;
  const factory SignUpState.loading() = _Loading;
  const factory SignUpState.sucess() = _Sucess;
  const factory SignUpState.error() = _Error;
}
