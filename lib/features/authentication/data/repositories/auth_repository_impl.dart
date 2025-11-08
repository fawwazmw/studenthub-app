import '../../domain/repositories/auth_repository.dart';
import '../../../../shared/domain/models/either.dart';
import '../../../../shared/domain/models/user.dart';
import '../../../../shared/exceptions/http_exception.dart';
import '../datasource/auth_remote_datasource.dart';
import '../../domain/models/auth_response.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;
  AuthRepositoryImpl(this.remote);

  @override
  Future<Either<AppException, AuthResponse>> login({required String email, required String password}) async {
    final result = await remote.postLogin(email, password);
    return result.fold(
      (l) => Left(l),
      (r) {
        // Backend returns: { success: true, message: "...", data: { user: {...}, token: "..." } }
        final data = r.data?['data'] as Map<String, dynamic>?;
        final token = data?['token'] as String?;
        final userData = data?['user'] as Map<String, dynamic>?;
        
        if (token == null || token.isEmpty) {
          return const Left(AppException('Token tidak ditemukan'));
        }
        if (userData == null) {
          return const Left(AppException('Data user tidak ditemukan'));
        }
        
        try {
          final user = User.fromJson(userData);
          return Right(AuthResponse(user: user, token: token));
        } catch (e) {
          return Left(AppException('Gagal memproses data user: ${e.toString()}'));
        }
      },
    );
  }

  @override
  Future<Either<AppException, AuthResponse>> register({required String name, required String email, required String password}) async {
    final result = await remote.postRegister(name, email, password);
    return result.fold(
      (l) => Left(l),
      (r) {
        // Backend returns: { success: true, message: "...", data: { user: {...}, token: "..." } }
        final data = r.data?['data'] as Map<String, dynamic>?;
        final token = data?['token'] as String?;
        final userData = data?['user'] as Map<String, dynamic>?;
        
        if (token == null || token.isEmpty) {
          return const Left(AppException('Token tidak ditemukan'));
        }
        if (userData == null) {
          return const Left(AppException('Data user tidak ditemukan'));
        }
        
        try {
          final user = User.fromJson(userData);
          return Right(AuthResponse(user: user, token: token));
        } catch (e) {
          return Left(AppException('Gagal memproses data user: ${e.toString()}'));
        }
      },
    );
  }
}
