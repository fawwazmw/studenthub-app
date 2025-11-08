import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../main/app_env.dart';
import '../../data/remote/dio_network_service.dart';
import '../../data/remote/network_service.dart';
import 'shared_preferences_storage_service_provider.dart';

final envInfoProvider = Provider<EnvInfo>((ref) => throw UnimplementedError('EnvInfo not initialized'));

final dioProvider = Provider<Dio>((ref) {
  return Dio();
});

final networkServiceProvider = Provider<NetworkService>((ref) {
  final dio = ref.watch(dioProvider);
  final env = ref.watch(envInfoProvider);
  final storage = ref.watch(storageServiceProvider);
  return DioNetworkService(dio, env, storage);
});

