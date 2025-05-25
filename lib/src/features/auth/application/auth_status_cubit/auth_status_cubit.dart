import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_status_state.dart';
part 'auth_status_cubit.freezed.dart';

class AuthStatusCubit extends Cubit<AuthStatusState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  AuthStatusCubit() : super(AuthStatusState.authenticated()) {
    checkAuthStatus();
  }

 Future<void>  checkAuthStatus()async {
    final user = _auth.currentUser;

    if (user != null) {
      emit(AuthStatusState.authenticated());
      
    } else {
      emit(AuthStatusState.unauthenticated());
    }
  }

  void logout() async {
    await _auth.signOut();
    emit(AuthStatusState.unauthenticated());
  }
}
