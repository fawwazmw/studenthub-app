import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/local/shared_prefs_storage_service.dart';
import '../../data/local/storage_service.dart';

final sharedPreferencesProvider = FutureProvider<SharedPreferences>((ref) async {
  return SharedPreferences.getInstance();
});

final storageServiceProvider = Provider<StorageService>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider).maybeWhen(data: (d) => d, orElse: () => null);
  if (prefs == null) {
    throw UnimplementedError('SharedPreferences belum siap');
  }
  return SharedPrefsStorageService(prefs);
});

