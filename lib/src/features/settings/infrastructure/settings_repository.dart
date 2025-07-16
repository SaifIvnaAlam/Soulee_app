import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:soulee/src/core/helpers/firebase_helper.dart';
import 'package:soulee/src/features/settings/components/profile_picture_privacy_selector.dart';
import 'package:soulee/src/features/settings/domain/interface/i_settings_repository.dart';
import 'package:soulee/src/features/auth/domain/models/user.dart'; // Userx, UserType

class SettingsRepository implements ISettingsRepository {
  static const String _privacyFieldKey = 'profilePicturePrivacy';

  /// Fetches the current Firebase user (from users collection)
  Future<Userx> _fetchCurrentUser() async {
    final userDoc = await FirebaseHelper.users.doc(FirebaseHelper.currentUserId).get();
    final userData = userDoc.data() as Map<String, dynamic>?;
    if (userData == null) throw Exception('User document not found');
    return Userx.fromMap(userData);
  }

  /// Returns the correct profile collection based on user type
  Future<CollectionReference> _getUserProfileCollection(Userx user) async {
    switch (user.userType) {
      case UserType.individual:
        return FirebaseHelper.individualProfile;
      case UserType.business:
        return FirebaseHelper.businessProfile;
      case UserType.professional:
        return FirebaseHelper.professionalProfile;
      case UserType.contentCreator:
        return FirebaseHelper.contentCreatorProfile;
      default:
        throw Exception('Unknown user type: ${user.userType}');
    }
  }

  @override
  Future<ProfilePicturePrivacy> getCurrentPrivacy() async {
    try {
      final user = await _fetchCurrentUser();
      final profileCollection = await _getUserProfileCollection(user);
      final profileDocRef = profileCollection.doc(user.refid);
      final profileDoc = await profileDocRef.get();
      final profileData = profileDoc.data() as Map<String, dynamic>?;

      if (profileData == null || !profileData.containsKey(_privacyFieldKey)) {
        await profileDocRef.set({_privacyFieldKey: ProfilePicturePrivacy.public.name}, SetOptions(merge: true));
        return ProfilePicturePrivacy.public;
      }

      final savedValue = profileData[_privacyFieldKey] as String;
      return ProfilePicturePrivacy.values.firstWhere(
        (value) => value.name == savedValue,
        orElse: () => ProfilePicturePrivacy.public,
      );
    } catch (error, stackTrace) {
      log('Error getting profile picture privacy: $error', stackTrace: stackTrace);
      return ProfilePicturePrivacy.public;
    }
  }

  @override
  Future<void> updateProfilePrivacy(ProfilePicturePrivacy newPrivacy) async {
    try {
      final user = await _fetchCurrentUser();
      final profileCollection = await _getUserProfileCollection(user);
      final profileDocRef = profileCollection.doc(user.refid);
      await profileDocRef.set({_privacyFieldKey: newPrivacy.name}, SetOptions(merge: true));
    } catch (error, stackTrace) {
      log('Error updating profile picture privacy: $error', stackTrace: stackTrace);
      rethrow;
    }
  }
}
