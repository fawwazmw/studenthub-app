import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/domain/providers/dio_network_service_provider.dart';
import '../../data/datasource/tasks_remote_datasource.dart';
import '../../data/repositories/tasks_repository_impl.dart';
import '../repositories/tasks_repository.dart';

final tasksRemoteDataSourceProvider = Provider<TasksRemoteDataSource>((ref) {
  final networkService = ref.watch(networkServiceProvider);
  return TasksRemoteDataSourceImpl(networkService);
});

final tasksRepositoryProvider = Provider<TasksRepository>((ref) {
  final remoteDataSource = ref.watch(tasksRemoteDataSourceProvider);
  return TasksRepositoryImpl(remoteDataSource);
});
