import '../../../../shared/data/remote/network_service.dart';
import '../../../../shared/domain/models/either.dart';
import '../../../../shared/exceptions/http_exception.dart';

abstract class DashboardRemoteDataSource {
  Future<Either<AppException, Map<String, dynamic>>> getDashboardData();
}

class DashboardRemoteDataSourceImpl implements DashboardRemoteDataSource {
  final NetworkService networkService;
  DashboardRemoteDataSourceImpl(this.networkService);

  @override
  Future<Either<AppException, Map<String, dynamic>>> getDashboardData() async {
    final response = await networkService.get<Map<String, dynamic>>('/dashboard');

    return response.fold(
      (error) => Left(error),
      (response) {
        try {
          final data = response.data?['data'] as Map<String, dynamic>;
          return Right(data);
        } catch (e) {
          return Left(AppException('Failed to parse dashboard data: $e'));
        }
      },
    );
  }
}

