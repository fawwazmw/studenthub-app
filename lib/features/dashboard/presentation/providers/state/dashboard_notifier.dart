import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../shared/mixins/exception_handler_mixin.dart';
import '../../../domain/providers/dashboard_providers.dart';
import 'dashboard_state.dart';

class DashboardNotifier extends StateNotifier<DashboardState> with ExceptionHandlerMixin {
  final Ref _ref;
  DashboardNotifier(this._ref) : super(DashboardState.initial());

  Future<void> load() async {
    state = DashboardState.loading();
    final repo = _ref.read(dashboardRepositoryProvider);
    final res = await repo.getDashboardData();
    state = res.fold(
      (l) => DashboardState.error(friendlyMessage(l)),
      (r) => DashboardState.loaded(r),
    );
  }
}

typedef DashboardNotifierProvider = StateNotifierProvider<DashboardNotifier, DashboardState>;

final dashboardNotifierProvider = StateNotifierProvider<DashboardNotifier, DashboardState>((ref) => DashboardNotifier(ref));
