import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../shared/mixins/exception_handler_mixin.dart';
import '../../../domain/providers/auth_providers.dart';
import '../../../../../shared/domain/providers/shared_preferences_storage_service_provider.dart';
import '../../../../../shared/globals.dart';
import 'auth_state.dart';

class AuthNotifier extends StateNotifier<AuthState> with ExceptionHandlerMixin {
  final Ref _ref;
  AuthNotifier(this._ref) : super(AuthState.initial());

  Future<void> login(String email, String password) async {
    state = AuthState.loading();
    final repo = _ref.read(authRepositoryProvider);
    final res = await repo.login(email: email, password: password);
    state = await res.fold(
      (l) async => AuthState.error(friendlyMessage(l)),
      (authResponse) async {
        // Persist token
        try {
          final storage = _ref.read(storageServiceProvider);
          await storage.setString(Globals.authTokenKey, authResponse.token);
        } catch (_) {}
        return AuthState.authenticated(authResponse.user, authResponse.token);
      },
    );
  }

  Future<void> register(String name, String email, String password) async {
    state = AuthState.loading();
    final repo = _ref.read(authRepositoryProvider);
    final res = await repo.register(name: name, email: email, password: password);
    state = await res.fold(
      (l) async => AuthState.error(friendlyMessage(l)),
      (authResponse) async {
        // Persist token
        try {
          final storage = _ref.read(storageServiceProvider);
          await storage.setString(Globals.authTokenKey, authResponse.token);
        } catch (_) {}
        return AuthState.authenticated(authResponse.user, authResponse.token);
      },
    );
  }
}

typedef AuthNotifierProvider = StateNotifierProvider<AuthNotifier, AuthState>;

final authNotifierProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) => AuthNotifier(ref));
