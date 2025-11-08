import '../../../../shared/domain/models/either.dart';
import '../../../../shared/domain/models/wellbeing_entry.dart';
import '../../../../shared/exceptions/http_exception.dart';

abstract class WellbeingRepository {
  Future<Either<AppException, List<WellbeingEntry>>> getEntries({
    DateTime? startDate,
    DateTime? endDate,
  });
  Future<Either<AppException, WellbeingEntry>> getEntryByDate(DateTime date);
  Future<Either<AppException, WellbeingEntry>> createEntry({
    required DateTime date,
    required int mood,
    required int energy,
    required int sleep,
    List<String>? activities,
    String? note,
  });
  Future<Either<AppException, WellbeingEntry>> updateEntry({
    required int id,
    int? mood,
    int? energy,
    int? sleep,
    List<String>? activities,
    String? note,
  });
  Future<Either<AppException, Map<String, dynamic>>> getStats({int days = 7});
}
