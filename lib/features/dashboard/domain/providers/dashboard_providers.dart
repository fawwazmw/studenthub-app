import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/domain/providers/dio_network_service_provider.dart';
import '../../data/datasource/dashboard_remote_datasource.dart';
import '../../data/repositories/dashboard_repository_impl.dart';
import '../repositories/dashboard_repository.dart';

final dashboardRemoteDataSourceProvider = Provider<DashboardRemoteDataSource>((ref) {
  final network = ref.watch(networkServiceProvider);
  return DashboardRemoteDataSourceImpl(network);
});

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  final remote = ref.watch(dashboardRemoteDataSourceProvider);
  return DashboardRepositoryImpl(remote);
});

