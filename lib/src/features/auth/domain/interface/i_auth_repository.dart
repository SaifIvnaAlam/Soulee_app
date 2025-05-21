import 'package:firebase_auth/firebase_auth.dart';
import 'package:soulee/src/features/auth/domain/models/user.dart';

abstract class IAuthRepository {
Future<bool> signUp({
    required String email,
    required String password,
    required DateTime dob,
    required String name,
    required UserType userType,
  });
  Future<User> signin({required String email, required String password});
  Future<bool> forgotPassword(String email);
}
