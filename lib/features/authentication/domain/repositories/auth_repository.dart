import '../../../../shared/domain/models/either.dart';
import '../../../../shared/exceptions/http_exception.dart';
import '../models/auth_response.dart';

abstract class AuthRepository {
  Future<Either<AppException, AuthResponse>> login({required String email, required String password});
  Future<Either<AppException, AuthResponse>> register({required String name, required String email, required String password});
}

