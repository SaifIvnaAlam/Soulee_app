import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:soulee/src/core/helpers/firebase_helper.dart';
import 'package:soulee/src/features/auth/domain/models/user.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';
import 'package:soulee/src/features/settings/presentation/components/profile_picture_privacy_selector.dart';
import 'package:soulee/src/features/settings/domain/interface/i_settings_repository.dart';

class SettingsRepository implements ISettingsRepository {
  static const String _privacyFieldKey = 'profilePicturePrivacy';

  final AuthRepository _authRepo = AuthRepository();

  // Returns the profile collection for the given user type
  CollectionReference _getProfileCollection(UserType userType) {
    switch (userType) {
      case UserType.individual:
        return FirebaseHelper.individualProfile;
      case UserType.business:
        return FirebaseHelper.businessProfile;
      case UserType.professional:
        return FirebaseHelper.professionalProfile;
      case UserType.contentCreator:
        return FirebaseHelper.contentCreatorProfile;
      default:
        throw Exception('Unknown user type: $userType');
    }
  }

  @override
  Future<ProfilePicturePrivacy> getCurrentPrivacy() async {
    try {
      final user = await _authRepo.getCurrentUserData();
      if (user == null) throw Exception('User not found');

      if (user.userType != UserType.individual) {
        // Only individual users have profile privacy settings
        return ProfilePicturePrivacy.public;
      }

      final profileCollection = _getProfileCollection(user.userType);
      final profileDoc = await profileCollection.doc(user.refid).get();
      final data = profileDoc.data() as Map<String, dynamic>?;

      if (data == null || !data.containsKey(_privacyFieldKey)) {
        await profileDoc.reference.set({_privacyFieldKey: ProfilePicturePrivacy.public.name}, SetOptions(merge: true));
        return ProfilePicturePrivacy.public;
      }

      final value = data[_privacyFieldKey] as String;
      return ProfilePicturePrivacy.values.firstWhere(
        (e) => e.name == value,
        orElse: () => ProfilePicturePrivacy.public,
      );
    } catch (e, st) {
      log('Error retrieving profile privacy: $e', stackTrace: st);
      return ProfilePicturePrivacy.public;
    }
  }

  @override
  Future<void> updateProfilePrivacy(ProfilePicturePrivacy newPrivacy) async {
    try {
      final user = await _authRepo.getCurrentUserData();
      if (user == null) throw Exception('User not found');

      if (user.userType != UserType.individual) {
        throw Exception('Privacy update not supported for this user type');
      }

      final profileCollection = _getProfileCollection(user.userType);
      final profileDocRef = profileCollection.doc(user.refid);

      await profileDocRef.set({_privacyFieldKey: newPrivacy.name}, SetOptions(merge: true));
    } catch (e, st) {
      log('Error updating profile privacy: $e', stackTrace: st);
      rethrow;
    }
  }
}
