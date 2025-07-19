import 'package:soulee/src/features/settings/components/profile_picture_privacy_selector.dart';

abstract class ISettingsRepository {
  Future<ProfilePicturePrivacy> getCurrentPrivacy();
  Future<void> updateProfilePrivacy(ProfilePicturePrivacy privacy);
}
