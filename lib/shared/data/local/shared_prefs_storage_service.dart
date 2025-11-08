import 'package:shared_preferences/shared_preferences.dart';

import 'storage_service.dart';

class SharedPrefsStorageService implements StorageService {
  final SharedPreferences prefs;
  SharedPrefsStorageService(this.prefs);

  @override
  Future<String?> getString(String key) async => prefs.getString(key);

  @override
  Future<bool> remove(String key) async => prefs.remove(key);

  @override
  Future<bool> setString(String key, String value) async => prefs.setString(key, value);
}

