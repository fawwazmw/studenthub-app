import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mocktail/mocktail.dart';

import 'package:studenthub_app/features/dashboard/domain/providers/dashboard_providers.dart';
import 'package:studenthub_app/features/dashboard/presentation/providers/state/dashboard_notifier.dart';
import 'package:studenthub_app/features/dashboard/presentation/providers/state/dashboard_state.dart';
import 'package:studenthub_app/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:studenthub_app/shared/domain/models/either.dart';
import 'package:studenthub_app/shared/exceptions/http_exception.dart';

class _MockDashboardRepository extends Mock implements DashboardRepository {}

void main() {
  test('DashboardNotifier loads greeting', () async {
    final mockRepo = _MockDashboardRepository();
    when(() => mockRepo.fetchGreeting()).thenAnswer((_) async => const Right('Halo!'));

    final container = ProviderContainer(overrides: [
      dashboardRepositoryProvider.overrideWithValue(mockRepo),
    ]);

    final notifier = container.read(dashboardNotifierProvider.notifier);
    await notifier.load();
    final state = container.read(dashboardNotifierProvider);
    expect(state.greeting, 'Halo!');
    container.dispose();
  });
}
