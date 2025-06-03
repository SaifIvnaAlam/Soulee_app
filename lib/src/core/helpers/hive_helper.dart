import 'package:hive_flutter/hive_flutter.dart';

class HiveHelper {
  static const String _boxName = 'appBox';
  static const String _firstTimeKey = 'isFirstTimeUser';

  // TODO: Move to a more secure storage solution
  static const String _spotifyAccessTokenKey = 'spotifyAccessToken';
  static const String _spotifyTokenExpiryKey = 'spotifyTokenExpiry';

  static Future<void> hiveOpenBox() async {
    await Hive.initFlutter();
    await Hive.openBox(_boxName);
  }

  static Future<bool> isFirstTimeUser() async {
    final box = await Hive.openBox(_boxName);
    return box.get(_firstTimeKey, defaultValue: true);
  }

  static Future<void> setFirstTimeComplete() async {
    final box = await Hive.openBox(_boxName);
    await box.put(_firstTimeKey, false);
  }

  // TODO: Move to a more secure storage solution
  // Spotify token storage
  static Future<void> saveSpotifyToken(String token, DateTime expiry) async {
    final box = Hive.box(_boxName);
    await box.put(_spotifyAccessTokenKey, token);
    await box.put(_spotifyTokenExpiryKey, expiry.toIso8601String());
  }

  static String? getSpotifyToken() {
    final box = Hive.box(_boxName);
    return box.get(_spotifyAccessTokenKey);
  }

  static DateTime? getSpotifyTokenExpiry() {
    final box = Hive.box(_boxName);
    final expiryString = box.get(_spotifyTokenExpiryKey);
    if (expiryString == null) return null;
    return DateTime.tryParse(expiryString);
  }

  static Future<void> clearSpotifyToken() async {
    final box = Hive.box(_boxName);
    await box.delete(_spotifyAccessTokenKey);
    await box.delete(_spotifyTokenExpiryKey);
  }
}
