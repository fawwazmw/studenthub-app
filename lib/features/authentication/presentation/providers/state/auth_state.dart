import '../../../../../shared/domain/models/user.dart';

class AuthState {
  final bool isLoading;
  final User? user;
  final String? token;
  final String? error;

  const AuthState({this.isLoading = false, this.user, this.token, this.error});

  factory AuthState.initial() => const AuthState();
  factory AuthState.loading() => const AuthState(isLoading: true);
  factory AuthState.authenticated(User user, String token) => AuthState(user: user, token: token);
  factory AuthState.error(String message) => AuthState(error: message);
}

