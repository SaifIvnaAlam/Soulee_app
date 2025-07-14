import 'package:soulee/src/core/utility/assets.dart';

class PublicAvatarHelper {
  final Map<String, String> _avatarAssetMap = {
    'malePlaceholder1Png': Assets.malePlaceholder1Png,
    'malePlaceholder2Png': Assets.malePlaceholder2Png,
    'malePlaceholder3Png': Assets.malePlaceholder3Png,
    'malePlaceholder4Png': Assets.malePlaceholder4Png,
    'malePlaceholder5Png': Assets.malePlaceholder5Png,
    'malePlaceholder6Png': Assets.malePlaceholder6Png,
    'malePlaceholder7Png': Assets.malePlaceholder7Png,
    'malePlaceholder8Png': Assets.malePlaceholder8Png,
    'malePlaceholder9Png': Assets.malePlaceholder9Png,
    'malePlaceholder10Png': Assets.malePlaceholder10Png,

    'femalePlaceholder1Png': Assets.femalePlaceholder1Png,
    'femalePlaceholder2Png': Assets.femalePlaceholder2Png,
    'femalePlaceholder3Png': Assets.femalePlaceholder3Png,
    'femalePlaceholder4Png': Assets.femalePlaceholder4Png,
    'femalePlaceholder5Png': Assets.femalePlaceholder5Png,
    'femalePlaceholder6Png': Assets.femalePlaceholder6Png,
    'femalePlaceholder7Png': Assets.femalePlaceholder7Png,
    'femalePlaceholder8Png': Assets.femalePlaceholder8Png,
    'femalePlaceholder9Png': Assets.femalePlaceholder9Png,
    'femalePlaceholder10Png': Assets.femalePlaceholder10Png,
  };

  String getAssetPath(String? variableName) {
    return _avatarAssetMap[variableName] ?? Assets.malePlaceholder1Png;
  }
}
