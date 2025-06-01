import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soulee/src/core/helpers/hive_helper.dart';
import 'package:soulee/src/features/auth/domain/interface/i_auth_repository.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
part 'auth_status_state.dart';
part 'auth_status_cubit.freezed.dart';

class AuthStatusCubit extends Cubit<AuthStatusState> {
  AuthStatusCubit(this._authRepository) : super(AuthStatusState.authenticated()) {
    checkAuthStatus();
  }

  final IAuthRepository _authRepository;

  Future<void> checkAuthStatus() async {
    //TODO

    // final isFirstTime = await HiveHelper.isFirstTimeUser();
    // if (isFirstTime) {
    //   FlutterNativeSplash.remove();
    //   emit(AuthStatusState.firstTime());
    //   return;
    // }

    final success = await _authRepository.isSignedin();

    FlutterNativeSplash.remove();

    if (success) {
      emit(AuthStatusState.authenticated());
    } else {
      emit(AuthStatusState.unauthenticated());
    }
  }

  // void logout() async {
  //   await _auth.signOut();
  //   emit(AuthStatusState.unauthenticated());
  // }
}
