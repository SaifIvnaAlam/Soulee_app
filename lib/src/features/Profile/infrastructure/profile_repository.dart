import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:soulee/src/core/helpers/firebase_helper.dart';
import 'package:soulee/src/features/auth/domain/models/individual_profile_dto.dart';
import 'package:soulee/src/features/auth/domain/models/user.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';

class ProfileRepository {
  Future<void> updateUserCoverPicture({required String imagePath}) async {
    try {
      var currentUser = await AuthRepository().getCurrentUserData();
      final storageRef = FirebaseStorage.instance.ref().child('cover_images/${currentUser!.uuid}.jpg');
      await storageRef.putFile(File(imagePath));
      final downloadUrl = await storageRef.getDownloadURL();
      final userDoc = FirebaseFirestore.instance.collection('users').doc(currentUser.uuid);
      await userDoc.set({'coverImageUrl': downloadUrl}, SetOptions(merge: true));
    } catch (e) {
      print("Error updating cover picture: $e");
      rethrow;
    }
  }

  Future<void> updateUserProfilePicture({required String uid, required String imagePath}) async {
    try {
      final storageRef = FirebaseStorage.instance.ref().child('profile_images/$uid.jpg');
      await storageRef.putFile(File(imagePath));
      final downloadUrl = await storageRef.getDownloadURL();

      final userDoc = FirebaseFirestore.instance.collection('users').doc(uid);
      await userDoc.set({'imageUrl': downloadUrl}, SetOptions(merge: true));
    } catch (e) {
      print("Error updating profile picture: $e");
      rethrow;
    }
  }

  Future<String> _uploadImage(String? imagePath, String uid) async {
    String imageUrl = "";
    if (imagePath != null) {
      final storageRef = FirebaseStorage.instance.ref().child('cover_images/$uid.jpg');
      await storageRef.putFile(File(imagePath));
      imageUrl = await storageRef.getDownloadURL();
    }
    return imageUrl;
  }

  Future<void> updateUserProfile(IndividualProfileDto individualProfile) async {
    try {
      final user = await AuthRepository().getCurrentUserData();
      final docRef = FirebaseHelper.individualProfile.doc(user!.refid);

      await docRef.update(individualProfile.toMap());
    } catch (e) {
      print("Error updating user profile: $e");
    }
  }

Future<void> updateInsight(String insight) async {
    try {
      var docSnap = await FirebaseHelper.currentUserDoc.get();

      final data = docSnap.data() as Map<String, dynamic>;
      var user = Userx.fromMap(data);
      if (user.userType == UserType.individual) {
        FirebaseHelper.individualProfile.doc(user.refid).update({'bio': 'This is the test bio'});
      }
      inspect(user);
    } catch (e) {
      log("Error updating Insight $e");
    }
  }
}
