import '../../../../shared/domain/models/either.dart';
import '../../../../shared/domain/models/task.dart';
import '../../../../shared/exceptions/http_exception.dart';
import '../../domain/repositories/tasks_repository.dart';
import '../datasource/tasks_remote_datasource.dart';

class TasksRepositoryImpl implements TasksRepository {
  final TasksRemoteDataSource remoteDataSource;

  TasksRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<AppException, List<Task>>> getAllTasks({
    String? category,
    bool? isDone,
    String? sortBy,
  }) {
    return remoteDataSource.getAllTasks(
      category: category,
      isDone: isDone,
      sortBy: sortBy,
    );
  }

  @override
  Future<Either<AppException, Task>> getTaskById(int id) {
    return remoteDataSource.getTaskById(id);
  }

  @override
  Future<Either<AppException, Task>> createTask({
    required String title,
    String? description,
    required String category,
    required DateTime dueDate,
    bool? isDone,
  }) {
    return remoteDataSource.createTask(
      title: title,
      description: description,
      category: category,
      dueDate: dueDate,
      isDone: isDone,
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
  }) {
    return remoteDataSource.updateTask(
      id: id,
      title: title,
      description: description,
      category: category,
      dueDate: dueDate,
      isDone: isDone,
    );
  }

  @override
  Future<Either<AppException, Task>> toggleTaskStatus(int id) {
    return remoteDataSource.toggleTaskStatus(id);
  }

  @override
  Future<Either<AppException, void>> deleteTask(int id) {
    return remoteDataSource.deleteTask(id);
  }

  @override
  Future<Either<AppException, List<Task>>> getUpcomingTasks({int limit = 5}) {
    return remoteDataSource.getUpcomingTasks(limit: limit);
  }
}
