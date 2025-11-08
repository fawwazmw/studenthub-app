import '../../../../shared/domain/models/either.dart';
import '../../../../shared/domain/models/task.dart';
import '../../../../shared/exceptions/http_exception.dart';

abstract class TasksRepository {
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
