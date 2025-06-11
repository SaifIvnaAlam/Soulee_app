import 'package:firebase_auth/firebase_auth.dart';
import 'package:soulee/src/features/auth/domain/models/individual_profile.dart';
import 'package:soulee/src/features/auth/domain/models/signup_dto.dart';

import '../models/user.dart';

abstract class IAuthRepository {
  Future<bool> signUp({required SignupDto signupDto});
  Future<User> signin({required String email, required String password});
  Future<bool> forgotPassword(String email);
  Future<bool> signOut();
  Future<bool> isSignedin();
  Future<Userx?> getCurrentUserData();
  Future<IndividualProfile?> getIndividualUserData({required String? refId});
}
