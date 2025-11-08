import '../../../../shared/domain/models/either.dart';
import '../../../../shared/domain/models/wellbeing_entry.dart';
import '../../../../shared/exceptions/http_exception.dart';
import '../../domain/repositories/wellbeing_repository.dart';
import '../datasource/wellbeing_remote_datasource.dart';

class WellbeingRepositoryImpl implements WellbeingRepository {
  final WellbeingRemoteDataSource remoteDataSource;

  WellbeingRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<AppException, List<WellbeingEntry>>> getEntries({
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return remoteDataSource.getEntries(startDate: startDate, endDate: endDate);
  }

  @override
  Future<Either<AppException, WellbeingEntry>> getEntryByDate(DateTime date) {
    return remoteDataSource.getEntryByDate(date);
  }

  @override
  Future<Either<AppException, WellbeingEntry>> createEntry({
    required DateTime date,
    required int mood,
    required int energy,
    required int sleep,
    List<String>? activities,
    String? note,
  }) {
    return remoteDataSource.createEntry(
      date: date,
      mood: mood,
      energy: energy,
      sleep: sleep,
      activities: activities,
      note: note,
    );
  }

  @override
  Future<Either<AppException, WellbeingEntry>> updateEntry({
    required int id,
    int? mood,
    int? energy,
    int? sleep,
    List<String>? activities,
    String? note,
  }) {
    return remoteDataSource.updateEntry(
      id: id,
      mood: mood,
      energy: energy,
      sleep: sleep,
      activities: activities,
      note: note,
    );
  }

  @override
  Future<Either<AppException, Map<String, dynamic>>> getStats({int days = 7}) {
    return remoteDataSource.getStats(days: days);
  }
}
