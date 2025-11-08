import 'package:dio/dio.dart';
import '../../../../shared/data/remote/network_service.dart';
import '../../../../shared/domain/models/either.dart';
import '../../../../shared/domain/models/task.dart';
import '../../../../shared/exceptions/http_exception.dart';

abstract class TasksRemoteDataSource {
  Future<Either<AppException, List<Task>>> getAllTasks({
    String? category,
    bool? isDone,
    String? sortBy,
  });
  Future<Either<AppException, Task>> getTaskById(int id);
  Future<Either<AppException, Task>> createTask({
    required String title,
    String? description,
    required String category,
    required DateTime dueDate,
    bool? isDone,
  });
  Future<Either<AppException, Task>> updateTask({
    required int id,
    String? title,
    String? description,
    String? category,
    DateTime? dueDate,
    bool? isDone,
  });
  Future<Either<AppException, Task>> toggleTaskStatus(int id);
  Future<Either<AppException, void>> deleteTask(int id);
  Future<Either<AppException, List<Task>>> getUpcomingTasks({int limit = 5});
}

class TasksRemoteDataSourceImpl implements TasksRemoteDataSource {
  final NetworkService networkService;
  TasksRemoteDataSourceImpl(this.networkService);

  @override
  Future<Either<AppException, List<Task>>> getAllTasks({
    String? category,
    bool? isDone,
    String? sortBy,
  }) async {
    final queryParams = <String, dynamic>{};
    if (category != null) queryParams['category'] = category;
    if (isDone != null) queryParams['isDone'] = isDone.toString();
    if (sortBy != null) queryParams['sortBy'] = sortBy;

    final response = await networkService.get<Map<String, dynamic>>(
      '/tasks',
      queryParameters: queryParams.isEmpty ? null : queryParams,
    );

    return response.fold(
      (error) => Left(error),
      (response) {
        try {
          final data = response.data?['data'] as List<dynamic>;
          final tasks = data.map((json) => Task.fromJson(json as Map<String, dynamic>)).toList();
          return Right(tasks);
        } catch (e) {
          return Left(AppException('Failed to parse tasks: $e'));
        }
      },
    );
  }

  @override
  Future<Either<AppException, Task>> getTaskById(int id) async {
    final response = await networkService.get<Map<String, dynamic>>('/tasks/$id');

    return response.fold(
      (error) => Left(error),
      (response) {
        try {
          final data = response.data?['data'] as Map<String, dynamic>;
          final task = Task.fromJson(data);
          return Right(task);
        } catch (e) {
          return Left(AppException('Failed to parse task: $e'));
        }
      },
    );
  }

  @override
  Future<Either<AppException, Task>> createTask({
    required String title,
    String? description,
    required String category,
    required DateTime dueDate,
    bool? isDone,
  }) async {
    final normalizedDueDate = dueDate.toUtc().toIso8601String();
    final response = await networkService.post<Map<String, dynamic>>(
      '/tasks',
      data: {
        'title': title,
        if (description != null) 'description': description,
        'category': category,
        'dueDate': normalizedDueDate,
        if (isDone != null) 'isDone': isDone,
      },
    );

    return response.fold(
      (error) => Left(error),
      (response) {
        try {
          final data = response.data?['data'] as Map<String, dynamic>;
          final task = Task.fromJson(data);
          return Right(task);
        } catch (e) {
          return Left(AppException('Failed to parse task: $e'));
        }
      },
    );
  }

  @override
  Future<Either<AppException, Task>> updateTask({
    required int id,
    String? title,
    String? description,
    String? category,
    DateTime? dueDate,
    bool? isDone,
  }) async {
    final payload = <String, dynamic>{
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (category != null) 'category': category,
      if (dueDate != null) 'dueDate': dueDate.toUtc().toIso8601String(),
      if (isDone != null) 'isDone': isDone,
    };

    final response = await networkService.put<Map<String, dynamic>>(
      '/tasks/$id',
      data: payload,
    );

    return response.fold(
      (error) => Left(error),
      (response) {
        try {
          final data = response.data?['data'] as Map<String, dynamic>;
          final task = Task.fromJson(data);
          return Right(task);
        } catch (e) {
          return Left(AppException('Failed to parse task: $e'));
        }
      },
    );
  }

  @override
  Future<Either<AppException, Task>> toggleTaskStatus(int id) async {
    final response = await networkService.put<Map<String, dynamic>>('/tasks/$id/toggle');

    return response.fold(
      (error) => Left(error),
      (response) {
        try {
          final data = response.data?['data'] as Map<String, dynamic>;
          final task = Task.fromJson(data);
          return Right(task);
        } catch (e) {
          return Left(AppException('Failed to parse task: $e'));
        }
      },
    );
  }

  @override
  Future<Either<AppException, void>> deleteTask(int id) async {
    final response = await networkService.delete<Map<String, dynamic>>('/tasks/$id');

    return response.fold(
      (error) => Left(error),
      (response) => const Right(null),
    );
  }

  @override
  Future<Either<AppException, List<Task>>> getUpcomingTasks({int limit = 5}) async {
    final response = await networkService.get<Map<String, dynamic>>(
      '/tasks/upcoming',
      queryParameters: {'limit': limit},
    );

    return response.fold(
      (error) => Left(error),
      (response) {
        try {
          final data = response.data?['data'] as List<dynamic>;
          final tasks = data.map((json) => Task.fromJson(json as Map<String, dynamic>)).toList();
          return Right(tasks);
        } catch (e) {
          return Left(AppException('Failed to parse tasks: $e'));
        }
      },
    );
  }
}
