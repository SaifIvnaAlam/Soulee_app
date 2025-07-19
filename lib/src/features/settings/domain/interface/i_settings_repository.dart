import 'package:soulee/src/features/settings/domain/models/screenshot_privacy.dart';
import 'package:soulee/src/features/settings/presentation/components/profile_picture_privacy_selector.dart';

abstract class ISettingsRepository {
  Future<ProfilePicturePrivacy> getCurrentProfilePicturePrivacy();
  Future<void> updateProfilePicturePrivacy(ProfilePicturePrivacy privacy);

  Future<ScreenshotPrivacy> getCurrentScreenshotPrivacy();
  Future<void> updateScreenshotPrivacy(ScreenshotPrivacy newPrivacy);
}
