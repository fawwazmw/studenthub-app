import '../../../../shared/domain/models/either.dart';
import '../../../../shared/exceptions/http_exception.dart';

abstract class DashboardRepository {
  Future<Either<AppException, Map<String, dynamic>>> getDashboardData();
}

