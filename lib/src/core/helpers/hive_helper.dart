import 'package:hive_flutter/hive_flutter.dart';

class HiveHelper {
  static const String _boxName = 'appBox';
  static const String _firstTimeKey = 'isFirstTimeUser';
  static const String _userIdKey = 'currentUserId';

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

  static Future<void> setCurrentUserId(String userId) async {
    final box = await Hive.openBox(_boxName);
    await box.put(_userIdKey, userId);
  }

  static Future<String?> getCurrentUserId() async {
    final box = await Hive.openBox(_boxName);
    return box.get(_userIdKey);
  }

  //TODO clear on logout
  static Future<void> clearCurrentUserId() async {
    final box = await Hive.openBox(_boxName);
    await box.delete(_userIdKey);
  }
}
