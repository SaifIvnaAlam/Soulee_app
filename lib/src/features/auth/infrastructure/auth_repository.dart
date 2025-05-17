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
  }) async {
    try {
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(email: email, password: password);

      final firebaseUser = userCredential.user;

      if (firebaseUser == null) {
        print('UserCredential returned null user');
        return false;
      }

      final uid = firebaseUser.uid;

      final user = Userx(uuid: uid, name: name, email: email, dob: dob.toIso8601String());
      await FirebaseHelper.users.doc(uid).set({...user.toMap()});

      return true;
    } catch (e) {
      print('Signup failed: $e');
      return false;
    }
  }

  @override
  Future<void> signin({required String email, required String password}) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception('Signin failed: $e');
    }
  }
}
