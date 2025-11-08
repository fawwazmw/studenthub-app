import '../../../../shared/data/remote/network_service.dart';
import '../../../../shared/domain/models/either.dart';
import '../../../../shared/domain/models/wellbeing_entry.dart';
import '../../../../shared/exceptions/http_exception.dart';

abstract class WellbeingRemoteDataSource {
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

class WellbeingRemoteDataSourceImpl implements WellbeingRemoteDataSource {
  final NetworkService networkService;
  WellbeingRemoteDataSourceImpl(this.networkService);

  @override
  Future<Either<AppException, List<WellbeingEntry>>> getEntries({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final queryParams = <String, dynamic>{};
    if (startDate != null) queryParams['startDate'] = startDate.toIso8601String();
    if (endDate != null) queryParams['endDate'] = endDate.toIso8601String();

    final response = await networkService.get<Map<String, dynamic>>(
      '/wellbeing',
      queryParameters: queryParams.isEmpty ? null : queryParams,
    );

    return response.fold(
      (error) => Left(error),
      (response) {
        try {
          final data = response.data?['data'] as List<dynamic>;
          final entries = data.map((json) => WellbeingEntry.fromJson(json as Map<String, dynamic>)).toList();
          return Right(entries);
        } catch (e) {
          return Left(AppException('Failed to parse wellbeing entries: $e'));
        }
      },
    );
  }

  @override
  Future<Either<AppException, WellbeingEntry>> getEntryByDate(DateTime date) async {
    final dateStr = date.toIso8601String().split('T')[0];
    final response = await networkService.get<Map<String, dynamic>>('/wellbeing/$dateStr');

    return response.fold(
      (error) => Left(error),
      (response) {
        try {
          final data = response.data?['data'] as Map<String, dynamic>;
          final entry = WellbeingEntry.fromJson(data);
          return Right(entry);
        } catch (e) {
          return Left(AppException('Failed to parse wellbeing entry: $e'));
        }
      },
    );
  }

  @override
  Future<Either<AppException, WellbeingEntry>> createEntry({
    required DateTime date,
    required int mood,
    required int energy,
    required int sleep,
    List<String>? activities,
    String? note,
  }) async {
    final response = await networkService.post<Map<String, dynamic>>(
      '/wellbeing',
      data: {
        'date': date.toIso8601String().split('T')[0],
        'mood': mood,
        'energy': energy,
        'sleep': sleep,
        if (activities != null) 'activities': activities,
        if (note != null) 'note': note,
      },
    );

    return response.fold(
      (error) => Left(error),
      (response) {
        try {
          final data = response.data?['data'] as Map<String, dynamic>;
          final entry = WellbeingEntry.fromJson(data);
          return Right(entry);
        } catch (e) {
          return Left(AppException('Failed to parse wellbeing entry: $e'));
        }
      },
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
  }) async {
    final response = await networkService.put<Map<String, dynamic>>(
      '/wellbeing/$id',
      data: {
        if (mood != null) 'mood': mood,
        if (energy != null) 'energy': energy,
        if (sleep != null) 'sleep': sleep,
        if (activities != null) 'activities': activities,
        if (note != null) 'note': note,
      },
    );

    return response.fold(
      (error) => Left(error),
      (response) {
        try {
          final data = response.data?['data'] as Map<String, dynamic>;
          final entry = WellbeingEntry.fromJson(data);
          return Right(entry);
        } catch (e) {
          return Left(AppException('Failed to parse wellbeing entry: $e'));
        }
      },
    );
  }

  @override
  Future<Either<AppException, Map<String, dynamic>>> getStats({int days = 7}) async {
    final response = await networkService.get<Map<String, dynamic>>(
      '/wellbeing/stats',
      queryParameters: {'days': days},
    );

    return response.fold(
      (error) => Left(error),
      (response) {
        try {
          final data = response.data?['data'] as Map<String, dynamic>;
          return Right(data);
        } catch (e) {
          return Left(AppException('Failed to parse wellbeing stats: $e'));
        }
      },
    );
  }
}
