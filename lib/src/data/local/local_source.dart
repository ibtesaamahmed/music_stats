import 'package:hive/hive.dart';
import 'package:music_stats/src/core/constants/app_keys.dart';

final class LocalSource {
  LocalSource(this.box);

  final Box<dynamic> box;

  Box get prefs => box;

  Future<void> setAge(final double age) => box.put(AppKeys.profileAge, age);

  double get getAge => box.get(AppKeys.profileAge, defaultValue: 0.0);

  Future<void> setCreativity(final int creativity) => box.put(AppKeys.profileCreativity, creativity);

  int get getCreativity => box.get(AppKeys.profileCreativity, defaultValue: 0);

  Future<void> setExtraVersion(final int extraVersion) => box.put(AppKeys.profileExtraVersion, extraVersion);

  int get getExtraVersion => box.get(AppKeys.profileExtraVersion, defaultValue: 0);

  Future<void> setEmpathy(final int empathy) => box.put(AppKeys.profileEmpathy, empathy);

  int get getEmpathy => box.get(AppKeys.profileEmpathy, defaultValue: 0);

  Future<void> setMood(final String key, final int value) async {
    if (value < 0 || value > 100) return;
    box.put(key, value);
    if (_getMaxMoodCount < value) {
      box.put(AppKeys.maxMoodCount, value);
      _setMaxMood(key);
    } else {
      int maxValue = 0;
      if (maxValue < getMood(AppKeys.positive)) {
        maxValue = getMood(AppKeys.positive);
        _setMaxMood(AppKeys.positive);
      }
      if (maxValue < getMood(AppKeys.sad)) {
        maxValue = getMood(AppKeys.sad);
        _setMaxMood(AppKeys.sad);
      }
      if (maxValue < getMood(AppKeys.neutral)) {
        maxValue = getMood(AppKeys.neutral);
        _setMaxMood(AppKeys.neutral);
      }
      box.put(AppKeys.maxMoodCount, maxValue);
    }
  }

  int getMood(final String key) => box.get(key, defaultValue: 0);

  int get _getMaxMoodCount => box.get(AppKeys.maxMoodCount, defaultValue: 0);

  Future<void> _setMaxMood(final String value) async {
    if (getMood(getMaxMood) < getMood(value)) {
      box.put(AppKeys.maxMood, value);
    }
  }

  String get getMaxMood => box.get(AppKeys.maxMood, defaultValue: 'positive');

  int getOthers(final String key) => box.get(key, defaultValue: 0);

  Future<void> setOthers(final String key, final int value) async {
    if (value < 0 || value > 100) return;
    await box.put(key, value);
  }
}
