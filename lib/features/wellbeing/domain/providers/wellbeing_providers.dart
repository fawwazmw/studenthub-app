import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/domain/providers/dio_network_service_provider.dart';
import '../../data/datasource/wellbeing_remote_datasource.dart';
import '../../data/repositories/wellbeing_repository_impl.dart';
import '../repositories/wellbeing_repository.dart';

final wellbeingRemoteDataSourceProvider = Provider<WellbeingRemoteDataSource>((ref) {
  final networkService = ref.watch(networkServiceProvider);
  return WellbeingRemoteDataSourceImpl(networkService);
});

final wellbeingRepositoryProvider = Provider<WellbeingRepository>((ref) {
  final remoteDataSource = ref.watch(wellbeingRemoteDataSourceProvider);
  return WellbeingRepositoryImpl(remoteDataSource);
});
