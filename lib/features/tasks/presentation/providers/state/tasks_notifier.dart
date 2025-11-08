import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../shared/domain/models/task.dart';
import '../../../../../shared/mixins/exception_handler_mixin.dart';
import '../../../domain/providers/tasks_providers.dart';
import '../../../domain/repositories/tasks_repository.dart';
import 'tasks_state.dart';

class TasksNotifier extends StateNotifier<TasksState> with ExceptionHandlerMixin {
  final TasksRepository _repository;

  TasksNotifier(this._repository) : super(const TasksState());

  Future<void> loadTasks({
    String? category,
    bool? isDone,
    String? sortBy,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await _repository.getAllTasks(
      category: category,
      isDone: isDone,
      sortBy: sortBy,
    );

    result.fold(
      (error) {
        state = state.copyWith(isLoading: false, error: error.message);
      },
      (tasks) {
        state = state.copyWith(isLoading: false, tasks: tasks, error: null);
      },
    );
  }

  Future<void> loadTaskById(int id) async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await _repository.getTaskById(id);

    result.fold(
      (error) {
        state = state.copyWith(isLoading: false, error: error.message);
      },
      (task) {
        state = state.copyWith(isLoading: false, selectedTask: task, error: null);
      },
    );
  }

  Future<bool> createTask({
    required String title,
    String? description,
    required String category,
    required DateTime dueDate,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await _repository.createTask(
      title: title,
      description: description,
      category: category,
      dueDate: dueDate,
    );

    return result.fold(
      (error) {
        state = state.copyWith(isLoading: false, error: error.message);
        return false;
      },
      (task) {
        state = state.copyWith(
          isLoading: false,
          tasks: [...state.tasks, task],
          error: null,
        );
        return true;
      },
    );
  }

  Future<bool> updateTask({
    required int id,
    String? title,
    String? description,
    String? category,
    DateTime? dueDate,
    bool? isDone,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await _repository.updateTask(
      id: id,
      title: title,
      description: description,
      category: category,
      dueDate: dueDate,
      isDone: isDone,
    );

    return result.fold(
      (error) {
        state = state.copyWith(isLoading: false, error: error.message);
        return false;
      },
      (updatedTask) {
        final updatedTasks = state.tasks.map((task) {
          return task.id == id ? updatedTask : task;
        }).toList();

        state = state.copyWith(
          isLoading: false,
          tasks: updatedTasks,
          selectedTask: updatedTask,
          error: null,
        );
        return true;
      },
    );
  }

  Future<bool> toggleTaskStatus(int id) async {
    final result = await _repository.toggleTaskStatus(id);

    return result.fold(
      (error) {
        state = state.copyWith(error: error.message);
        return false;
      },
      (updatedTask) {
        final updatedTasks = state.tasks.map((task) {
          return task.id == id ? updatedTask : task;
        }).toList();

        state = state.copyWith(tasks: updatedTasks, error: null);
        return true;
      },
    );
  }

  Future<bool> deleteTask(int id) async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await _repository.deleteTask(id);

    return result.fold(
      (error) {
        state = state.copyWith(isLoading: false, error: error.message);
        return false;
      },
      (_) {
        final updatedTasks = state.tasks.where((task) => task.id != id).toList();
        state = state.copyWith(isLoading: false, tasks: updatedTasks, error: null);
        return true;
      },
    );
  }

  Future<void> loadUpcomingTasks({int limit = 5}) async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await _repository.getUpcomingTasks(limit: limit);

    result.fold(
      (error) {
        state = state.copyWith(isLoading: false, error: error.message);
      },
      (tasks) {
        state = state.copyWith(isLoading: false, tasks: tasks, error: null);
      },
    );
  }
}

final tasksNotifierProvider = StateNotifierProvider<TasksNotifier, TasksState>((ref) {
  final repository = ref.watch(tasksRepositoryProvider);
  return TasksNotifier(repository);
});
