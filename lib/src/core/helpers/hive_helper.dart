import 'package:hive_flutter/hive_flutter.dart';

class HiveHelper {
  static const String _boxName = 'appBox';
  static const String _firstTimeKey = 'isFirstTimeUser';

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
}
