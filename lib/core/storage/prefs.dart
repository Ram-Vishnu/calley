import 'package:shared_preferences/shared_preferences.dart';
import '../constants/storage_keys.dart';

class PrefsService {
  final SharedPreferences _prefs;

  PrefsService(this._prefs);

  static Future<PrefsService> getInstance() async {
    final prefs = await SharedPreferences.getInstance();
    return PrefsService(prefs);
  }

  String getLanguageCode() {
    return _prefs.getString(StorageKeys.languageCode) ?? 'en';
  }

  Future<bool> setLanguageCode(String code) async {
    return await _prefs.setString(StorageKeys.languageCode, code);
  }

  String getThemeMode() {
    return _prefs.getString(StorageKeys.themeMode) ?? 'system';
  }

  Future<bool> setThemeMode(String mode) async {
    return await _prefs.setString(StorageKeys.themeMode, mode);
  }

  bool isFirstLaunch() {
    return _prefs.getBool(StorageKeys.isFirstLaunch) ?? true;
  }

  Future<bool> setFirstLaunchCompleted() async {
    return await _prefs.setBool(StorageKeys.isFirstLaunch, false);
  }

  bool isDemoMode() => _prefs.getBool(StorageKeys.isDemoMode) ?? false;

  Future<bool> setDemoMode(bool value) async {
    return await _prefs.setBool(StorageKeys.isDemoMode, value);
  }

  Future<bool> saveUserData({
    required String name,
    required String email,
    required String phone,
  }) async {
    await _prefs.setString(StorageKeys.userName, name);
    await _prefs.setString(StorageKeys.userEmail, email);
    await _prefs.setString(StorageKeys.userPhone, phone);
    return true;
  }

  String getUserName() => _prefs.getString(StorageKeys.userName) ?? 'Swati';
  String getUserEmail() => _prefs.getString(StorageKeys.userEmail) ?? 'swati@example.com';
  String getUserPhone() => _prefs.getString(StorageKeys.userPhone) ?? '+91 7676286522';

  String? getSelectedListId() => _prefs.getString(StorageKeys.selectedListId);
  String? getSelectedListName() => _prefs.getString(StorageKeys.selectedListName);

  Future<void> setSelectedList(String id, String name) async {
    await _prefs.setString(StorageKeys.selectedListId, id);
    await _prefs.setString(StorageKeys.selectedListName, name);
  }

  Future<void> clearSelectedList() async {
    await _prefs.remove(StorageKeys.selectedListId);
    await _prefs.remove(StorageKeys.selectedListName);
  }
}
