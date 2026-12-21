import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/learning_level.dart';

class ProfileService extends ChangeNotifier {
  ProfileService(this._prefs) {
    _completedOnboarding = _prefs.getBool(_onboardingKey) ?? false;
    _level = LearningLevel.fromId(_prefs.getString(_levelKey));
  }

  static const _onboardingKey = 'onboarding_done_v1';
  static const _levelKey = 'learning_level_v1';

  final SharedPreferences _prefs;
  bool _completedOnboarding = false;
  LearningLevel _level = LearningLevel.pemula;

  bool get completedOnboarding => _completedOnboarding;
  LearningLevel get level => _level;

  Future<void> saveLevel(LearningLevel level) async {
    await _prefs.setString(_levelKey, level.id);
    await _prefs.setBool(_onboardingKey, true);
    _level = level;
    _completedOnboarding = true;
    notifyListeners();
  }

  Future<void> skipOnboarding() async {
    await _prefs.setBool(_onboardingKey, true);
    _completedOnboarding = true;
    notifyListeners();
  }
}
