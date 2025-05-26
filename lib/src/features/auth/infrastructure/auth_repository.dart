import 'dart:developer';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:soulee/src/core/helpers/firebase_helper.dart';
import 'package:soulee/src/features/auth/domain/interface/i_auth_repository.dart';
import 'package:soulee/src/features/auth/domain/models/business_p.dart';
import 'package:soulee/src/features/auth/domain/models/content_creator_p.dart';
import 'package:soulee/src/features/auth/domain/models/individual_p.dart';
import 'package:soulee/src/features/auth/domain/models/professional_p.dart';
import 'package:soulee/src/features/auth/domain/models/user.dart';

class AuthRepository implements IAuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  //Todo: Handle account already exists
  @override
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
  }) async {
    try {
      // Create user
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);

      final firebaseUser = userCredential.user;
      await firebaseUser!.sendEmailVerification();

      final uid = firebaseUser.uid;

      String imageUrl = "";
      if (imageFile != null) {
        final storageRef = FirebaseStorage.instance.ref().child(
          'profile_images/$uid.jpg',
        );
        await storageRef.putFile(imageFile);
        imageUrl = await storageRef.getDownloadURL();
      }

      final user = Userx(
        imageUrl: imageUrl,
        uuid: uid,
        name: name,
        email: email,
        userType: userType,
        deviceId: deviceId,
        isProfileCompleted: false,
        isVerifed: false,
        phoneNumber: phoneNumber,
      );
      await FirebaseHelper.users.doc(uid).set(user.toMap());

      if (userType == UserType.individual) {
        final businessUser = IndividualProfile(
          id: uid,
          currentAddress: currentAddress ?? '',
          dob: dob ?? '',
          gender: gender ?? '',
        );

        await FirebaseHelper.individualProfile
            .doc(uid)
            .set(businessUser.toMap());
      } else if (userType == UserType.business) {
        final businessUser = BusinessProfile(
          id: uid,
          ownerName: ownerName ?? '',
          regiNumber: regiNumber ?? '',
          currentAddress: currentAddress ?? '',
        );

        await FirebaseHelper.businessProfile.doc(uid).set(businessUser.toMap());
      } else if (userType == UserType.contentCreator) {
        final businessUser = ContentCreatorProfile(
          id: uid,
          ownerName: ownerName ?? '',
          currentAddress: currentAddress ?? '',
          category: category ?? '',
          foundingDate: foundingDate ?? '',
          gender: creatorGender ?? '',
          teamCount: teamCount ?? 0,
        );

        await FirebaseHelper.contentCreatorProfile
            .doc(uid)
            .set(businessUser.toMap());
      } else if (userType == UserType.professional) {
        final businessUser = ProfessionalProfile(
          id: uid,
          availability: availability ?? '',
          company: company ?? '',
          designation: designation ?? '',
          industry: industry ?? '',
          professional: professional ?? '',
        );

        await FirebaseHelper.professionalProfile
            .doc(uid)
            .set(businessUser.toMap());
      }

      return true;
    } catch (e) {
      log('Signup failed: $e');
      return false;
    }
  }

  @override
  Future<User> signin({required String email, required String password}) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = credential.user;

      if (user == null) {
        throw FirebaseAuthException(
          code: 'USER_NULL',
          message: 'No user found in credential.',
        );
      }

      if (!user.emailVerified) {
        await _auth.signOut();
        throw FirebaseAuthException(
          code: 'EMAIL_NOT_VERIFIED',
          message:
              'Email is not verified. Please verify your email before signing in.',
        );
      }

      checkAndUpdateDeviceId(user.uid);

      return user;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception('Signin failed: $e');
    }
  }

  Future<void> checkAndUpdateDeviceId(String userId) async {
    final doc = await FirebaseHelper.users.doc(userId).get();

    final storedDeviceId =
        (doc.data() as Map<String, dynamic>?)?['deviceId'] as String? ?? '';

    FirebaseMessaging messaging = FirebaseMessaging.instance;
    await messaging.requestPermission();

    String? currentDeviceId = await messaging.getToken();

    if (currentDeviceId == null) {
      return;
    }

    if (currentDeviceId != storedDeviceId) {
      await FirebaseHelper.users.doc(userId).update({
        'deviceId': currentDeviceId,
      });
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

  Future<Userx?> getCurrentUserData() async {
    try {
      final firebaseUser = _auth.currentUser;

      if (firebaseUser == null) {
        log('No user is currently signed in.');
        return null;
      }

      final userDoc = await FirebaseHelper.users.doc(firebaseUser.uid).get();

      if (!userDoc.exists) {
        log('User document does not exist in Firestore.');
        return null;
      }

      final data = userDoc.data();
      if (data == null || data is! Map<String, dynamic>) {
        log('Invalid user data format.');
        return null;
      }

      final userx = Userx.fromMap(data);
      return userx;
    } catch (e) {
      log('Failed to fetch current user data: $e');
      return null;
    }
  }

  @override
  Future<bool> signOut() async {
    try {
      await _auth.signOut();
      log('User signed out successfully.');
      return true;
    } catch (e) {
      log('Sign out failed: $e');
      return false;
    }
  }

  @override
  Future<bool> isSignedin() async {
    try {
      final user = _auth.currentUser;
      if (user != null) {
        log('User signed in: ${user.email}');
        return true;
      } else {
        log('User NOT signed in');
        return false;
      }
    } catch (e) {
      log(e.toString());
      return false;
    }
  }
}
