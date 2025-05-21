import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:soulee/src/core/helpers/firebase_helper.dart';
import 'package:soulee/src/features/auth/domain/interface/i_auth_repository.dart';
import 'package:soulee/src/features/auth/domain/models/user.dart';

class AuthRepository implements IAuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  //Todo: Handle account already exists
  @override
  Future<bool> signUp({
    required String email,
    required String password,
    required DateTime dob,
    required String name,
    required UserType userType
  }) async {
    try {
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(email: email, password: password);

      final firebaseUser = userCredential.user;
      await firebaseUser!.sendEmailVerification();

      final uid = firebaseUser.uid;

      final user = Userx(
        uuid: uid,
        name: name,
        email: email,
        dob: dob.toIso8601String(),
        userType: userType,
        deviceId: '',
        isProfileCompleted: false,
        isVerifed: false,
      );
      await FirebaseHelper.users.doc(uid).set({...user.toMap()});

      return true;
    } catch (e) {
      log('Signup failed: $e');
      return false;
    }
  }

@override
Future<User> signin({required String email, required String password}) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(email: email, password: password);
      final user = credential.user;

      if (user == null) {
        throw FirebaseAuthException(code: 'USER_NULL', message: 'No user found in credential.');
      }

      return user;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception('Signin failed: $e');
    }
  }

  @override
  Future<bool> forgotPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      log('Password reset email sent to $email');
      return true;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        log('No user found with this email.');
      } else if (e.code == 'invalid-email') {
        log('The email address is not valid.');
      } else {
        log('Forgot password failed with FirebaseAuthException: ${e.message}');
      }
      return false;
    } catch (e) {
      log('Forgot password failed: $e');
      return false;
    }
  }
}
