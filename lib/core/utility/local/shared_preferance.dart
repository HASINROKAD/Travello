import 'package:shared_preferences/shared_preferences.dart';

class Sharedpreferance {
  static SharedPreferences? _prefs;

  /// Call this once (usually in main())
  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  static const String isLoginKey = 'isLogin';
  static const String isOnboardingSeenKey = 'onboardingSeen';

  Future<void> saveLoginSession(bool value) async {
    await _prefs!.setBool(isLoginKey, value);
  }

  Future<bool> isLoggedIn() async {
    return _prefs!.getBool(isLoginKey) ?? false;
  }

  Future<void> setOnboardingSeen() async {
    await _prefs!.setBool(isOnboardingSeenKey, true);
  }

  Future<bool> isOnboardingSeen() async {
    return _prefs!.getBool(isOnboardingSeenKey) ?? false;
  }

  Future<void> logOut() async {
    await _prefs!.clear();
  }

  Future<void> logOutKey() async {
    await _prefs!.setBool(isLoginKey, false);
  }
}
