import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:soulee/src/features/auth/domain/models/user.dart';

abstract class IAuthRepository {
  Future<bool> signUp({
    required String email,
    required String password,
    required String dob,
    required String gender,
    required String name,
    required UserType userType,
    String? phoneNumber,
    File? imageFile,
    required String deviceId,
  });
  Future<User> signin({required String email, required String password});
  Future<bool> forgotPassword(String email);
  Future<bool> signOut();
  Future<bool> isSignedin();
}
