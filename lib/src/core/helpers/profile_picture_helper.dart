import 'dart:developer';

import 'package:soulee/src/core/helpers/public_avatar_helper.dart';
import 'package:soulee/src/features/auth/domain/models/individual_profile_model.dart';
import 'package:soulee/src/features/auth/domain/models/user.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';
import 'package:soulee/src/features/knot/infrustructure/knot_repository.dart';
import 'package:soulee/src/features/settings/components/profile_picture_privacy_selector.dart';

class ProfilePictureHelper {
  final _authRepository = AuthRepository();
  final _knotRepository = KnotRepository();
  final _publicAvatarHelper = PublicAvatarHelper();

  Future<String?> getProfilePictureUrl(String otherUserId) async {
    try {
      // Fetch user data
      final Userx? otherUser = await _authRepository.getUserDataByUuid(otherUserId);
      if (otherUser == null || otherUser.userType != UserType.individual) return null;

      // Fetch privacy settings and public avatar
      final IndividualProfileModel? otherUserData = await _authRepository.getIndividualUserData(refId: otherUser.refid);

      final privacy = otherUserData?.profilePicturePrivacy ?? ProfilePicturePrivacy.public;

      // Check privacy
      switch (privacy) {
        case "ProfilePicturePrivacy.public":
          return otherUser.imageUrl;

        case "ProfilePicturePrivacy.knots":
          final isKnotted = await _knotRepository.isAlreadyKnotted(otherUserId);
          return isKnotted ? otherUser.imageUrl : _publicAvatarHelper.getAssetPath(otherUserData?.publicAvatar);

        case "ProfilePicturePrivacy.onlyMe":
          return _publicAvatarHelper.getAssetPath(otherUserData?.publicAvatar);
        default:
          return otherUser.imageUrl;
      }
    } catch (e) {
      log(e.toString());
      return null;
    }
  }
}
