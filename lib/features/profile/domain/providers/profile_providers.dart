import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/domain/providers/dio_network_service_provider.dart';
import '../../data/datasource/profile_remote_datasource.dart';
import '../../data/repositories/profile_repository_impl.dart';
import '../repositories/profile_repository.dart';

final profileRemoteDataSourceProvider = Provider<ProfileRemoteDataSource>((ref) {
  final networkService = ref.watch(networkServiceProvider);
  return ProfileRemoteDataSourceImpl(networkService);
});

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  final remoteDataSource = ref.watch(profileRemoteDataSourceProvider);
  return ProfileRepositoryImpl(remoteDataSource);
});
