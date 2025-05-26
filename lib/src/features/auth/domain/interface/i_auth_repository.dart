import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:soulee/src/features/auth/domain/models/user.dart';

abstract class IAuthRepository {
  Future<bool> signUp({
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
  });
  Future<User> signin({required String email, required String password});
  Future<bool> forgotPassword(String email);
  Future<bool> signOut();
  Future<bool> isSignedin();
}
