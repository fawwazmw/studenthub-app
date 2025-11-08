import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/domain/providers/dio_network_service_provider.dart';
import '../../data/datasource/auth_remote_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../repositories/auth_repository.dart';

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  final network = ref.watch(networkServiceProvider);
  return AuthRemoteDataSourceImpl(network);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final remote = ref.watch(authRemoteDataSourceProvider);
  return AuthRepositoryImpl(remote);
});

