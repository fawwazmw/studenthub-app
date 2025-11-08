import '../../domain/repositories/dashboard_repository.dart';
import '../../../../shared/domain/models/either.dart';
import '../../../../shared/exceptions/http_exception.dart';
import '../datasource/dashboard_remote_datasource.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardRemoteDataSource remote;
  DashboardRepositoryImpl(this.remote);

  @override
  Future<Either<AppException, Map<String, dynamic>>> getDashboardData() => remote.getDashboardData();
}

