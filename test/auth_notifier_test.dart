import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mocktail/mocktail.dart';

import 'package:studenthub_app/features/authentication/domain/providers/auth_providers.dart';
import 'package:studenthub_app/features/authentication/domain/repositories/auth_repository.dart';
import 'package:studenthub_app/features/authentication/presentation/providers/state/auth_notifier.dart';
import 'package:studenthub_app/features/authentication/presentation/providers/state/auth_state.dart';
import 'package:studenthub_app/shared/domain/models/either.dart';
import 'package:studenthub_app/shared/exceptions/http_exception.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  test('AuthNotifier transitions Loading → Authenticated', () async {
    final mockRepo = _MockAuthRepository();
    when(() => mockRepo.login(email: any(named: 'email'), password: any(named: 'password')))
        .thenAnswer((_) async => const Right('token-123'));

    final container = ProviderContainer(overrides: [
      authRepositoryProvider.overrideWithValue(mockRepo),
    ]);

    final notifier = container.read(authNotifierProvider.notifier);
    expect(container.read(authNotifierProvider), isA<AuthState>());
    await notifier.login('user@example.com', 'password');
    final state = container.read(authNotifierProvider);
    expect(state.token, 'token-123');
    container.dispose();
  });

  test('AuthNotifier transitions Loading → Error', () async {
    final mockRepo = _MockAuthRepository();
    when(() => mockRepo.login(email: any(named: 'email'), password: any(named: 'password')))
        .thenAnswer((_) async => const Left(AppException('Invalid')));

    final container = ProviderContainer(overrides: [
      authRepositoryProvider.overrideWithValue(mockRepo),
    ]);

    final notifier = container.read(authNotifierProvider.notifier);
    await notifier.login('wrong@example.com', 'bad');
    final state = container.read(authNotifierProvider);
    expect(state.error, isNotNull);
    container.dispose();
  });
}
