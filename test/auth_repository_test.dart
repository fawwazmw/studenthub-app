import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dio/dio.dart';

import 'package:studenthub_app/features/authentication/data/datasource/auth_remote_datasource.dart';
import 'package:studenthub_app/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:studenthub_app/shared/exceptions/http_exception.dart';
import 'package:studenthub_app/shared/domain/models/either.dart';

class _MockAuthRemote extends Mock implements AuthRemoteDataSource {}

void main() {
  group('AuthRepository', () {
    late _MockAuthRemote remote;
    late AuthRepositoryImpl repo;

    setUp(() {
      remote = _MockAuthRemote();
      repo = AuthRepositoryImpl(remote);
    });

    test('login success returns token', () async {
      when(() => remote.postLogin(any(), any())).thenAnswer((_) async =>
          Right<Response<Map<String, dynamic>>>(Response(requestOptions: RequestOptions(path: '/auth/login'), data: {'token': 'abc'})));

      final res = await repo.login(email: 'a', password: 'b');
      expect(res, isA<Right>());
      expect((res as Right).value, 'abc');
    });

    test('login failure returns AppException', () async {
      when(() => remote.postLogin(any(), any())).thenAnswer((_) async => const Left<AppException, Response<Map<String, dynamic>>>(AppException('invalid')));

      final res = await repo.login(email: 'a', password: 'b');
      expect(res, isA<Left>());
      expect(((res as Left).value as AppException).message, 'invalid');
    });
  });
}
