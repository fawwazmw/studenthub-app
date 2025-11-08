import 'package:dio/dio.dart';

import '../../../../shared/data/remote/network_service.dart';
import '../../../../shared/domain/models/either.dart';
import '../../../../shared/exceptions/http_exception.dart';

abstract class AuthRemoteDataSource {
  Future<Either<AppException, Response<Map<String, dynamic>>>> postLogin(String email, String password);
  Future<Either<AppException, Response<Map<String, dynamic>>>> postRegister(String name, String email, String password);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final NetworkService networkService;
  AuthRemoteDataSourceImpl(this.networkService);

  @override
  Future<Either<AppException, Response<Map<String, dynamic>>>> postLogin(String email, String password) async {
    return networkService.post<Map<String, dynamic>>('/auth/login', data: {
      'email': email,
      'password': password,
    });
  }

  @override
  Future<Either<AppException, Response<Map<String, dynamic>>>> postRegister(String name, String email, String password) async {
    return networkService.post<Map<String, dynamic>>('/auth/register', data: {
      'name': name,
      'email': email,
      'password': password,
    });
  }
}
